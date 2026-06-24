from setuptools import setup

setup(
    name="py-setup-py",
    version="1.0.0",
    py_modules=["main"],
    install_requires=[
        "flask==3.1.3",
        "gunicorn==26.0.0",
    ],
)
