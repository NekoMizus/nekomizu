document.querySelectorAll("#Gallery img").forEach(img => {
    img.style.cursor = "zoom-in";

    img.addEventListener("click", event => {
        event.preventDefault();

        const dialog = document.createElement("dialog");
        const image = document.createElement("img");
        const anchor = img.closest("a");

        dialog.style.cssText = `
            background: #232323;
            color: white;
            border: none;
            text-align: center;
            padding: 12px;
        `;

        image.src = img.src;
        image.alt = img.alt;

        image.style.cssText = `
            max-width: 90vw;
            max-height: 85vh;
            object-fit: contain;
            display: block;
        `;

        dialog.appendChild(image);

        if (anchor) {
            const source = document.createElement("a");
            source.href = anchor.href;
            source.textContent = "By: " + image.alt;
            source.target = "_blank";
            source.rel = "noopener noreferrer";
            source.style.color = "#FDFD96";

            dialog.appendChild(source);
        }

        dialog.addEventListener("click", event => {
            if (event.target === dialog)
                dialog.close();
        });

        dialog.addEventListener("close", () => {
            dialog.remove();
        });

        document.body.appendChild(dialog);
        dialog.showModal();
    });
});