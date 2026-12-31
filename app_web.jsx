import React, { useEffect } from "react";
import ReactDOM from "react-dom/client";

import {
    BrowserRouter,
    Routes,
    Route
} from "react-router-dom";

import { routes } from "./routes.jsx";


/*
 * Page metadata.
 */
function Headers({ title, canonical }) {

    useEffect(() => {

        const previousTitle = document.title;

        if (title) {
            document.title = title;
        }

        let canonicalLink = document.head.querySelector(
            'link[rel="canonical"]'
        );

        const previousCanonical = canonicalLink?.href;
        const createdCanonical = !canonicalLink;

        if (canonical) {

            if (!canonicalLink) {
                canonicalLink = document.createElement("link");
                canonicalLink.rel = "canonical";
                document.head.appendChild(canonicalLink);
            }

            canonicalLink.href = canonical;
        }

        return () => {

            document.title = previousTitle;

            if (createdCanonical) {
                canonicalLink?.remove();
            }
            else if (canonicalLink && previousCanonical) {
                canonicalLink.href = previousCanonical;
            }

        };

    }, [title, canonical]);

    return null;
}


/*
 * Not found page.
 */
function NotFound() {

    useEffect(() => {
        document.title = "Page Not Found - THSC Online";
    }, []);

    return (
        <main className="not-found-page">

            <div className="not-found-content">

                <div className="not-found-code">
                    404
                </div>

                <h1>Page not found</h1>

                <p>
                    Sorry, the page you're looking for
                    doesn't exist or may have been moved.
                </p>

                <a href="/s/" className="not-found-home">
                    Return to THSC Online
                </a>

            </div>

        </main>
    );
}


/*
 * Website routes.
 */
function App() {

    return (
        <BrowserRouter>

            <Routes>

                {routes.map(
                    ({
                        path,
                        component: Component,
                        title,
                        canonical
                    }) => (

                        <Route
                            key={path}
                            path={path}
                            element={
                                <>
                                    <Headers
                                        title={title}
                                        canonical={canonical}
                                    />

                                    <Component />
                                </>
                            }
                        />

                    )
                )}

                {/* Unknown application routes */}
                <Route
                    path="*"
                    element={<NotFound />}
                />

            </Routes>

        </BrowserRouter>
    );
}


/*
 * Mount React.
 *
 * index.html supplies the mount element.
 */
const root = document.getElementById("react-root");

if (root) {


	if (root) {
		const currentPath = window.location.pathname;

		const isGeneratedRoute =
			currentPath.includes("/s/v/") ||
			currentPath.includes("/s/v_standalone/") ||
			currentPath.includes("/s/em/") ||
			currentPath.includes("/s/em_standalone/");

		if (!isGeneratedRoute) {
			const heading = document.createElement("h1");
			heading.textContent = "thsconline";
			root.before(heading);
		}

		ReactDOM
			.createRoot(root)
			.render(<App />);
	}
}