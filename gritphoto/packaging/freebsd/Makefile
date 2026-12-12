PORTNAME=	gritphoto
DISTVERSION=	1.90.7
CATEGORIES=	graphics python
MASTER_SITES=	https://github.com/nodemode-ai/formcompiler/releases/download/gritphoto-v${DISTVERSION}/
DISTFILES=	gritphoto-web.tar.gz
DIST_SUBDIR=	${PORTNAME}-${DISTVERSION}

MAINTAINER=	mackin@nodemode.ai
COMMENT=	Layered image editor: the engine and the web page
WWW=		https://github.com/nodemode-ai/gritphoto

LICENSE=	APACHE20

RUN_DEPENDS=	${PYTHON_PKGNAMEPREFIX}fastapi>0:www/py-fastapi@${PY_FLAVOR} \
		${PYTHON_PKGNAMEPREFIX}numpy>=0:math/py-numpy@${PY_FLAVOR} \
		${PYTHON_PKGNAMEPREFIX}pillow>=0:graphics/py-pillow@${PY_FLAVOR} \
		${PYTHON_PKGNAMEPREFIX}python-multipart>0:www/py-python-multipart@${PY_FLAVOR} \
		${PYTHON_PKGNAMEPREFIX}uvicorn>0:www/py-uvicorn@${PY_FLAVOR}

USES=		python:3.11+
NO_ARCH=	yes
NO_BUILD=	yes
WRKSRC=		${WRKDIR}

post-patch:
	${REINPLACE_CMD} -e 's|python3|${PYTHON_CMD}|' ${WRKSRC}/usr/bin/gritphoto

do-install:
	${MKDIR} ${STAGEDIR}${PREFIX}/lib/gritphoto ${STAGEDIR}${PREFIX}/share/applications
	cd ${WRKSRC}/usr/lib/gritphoto && ${COPYTREE_SHARE} . ${STAGEDIR}${PREFIX}/lib/gritphoto
	${INSTALL_SCRIPT} ${WRKSRC}/usr/bin/gritphoto ${STAGEDIR}${PREFIX}/bin/gritphoto
	${INSTALL_DATA} ${WRKSRC}/usr/share/applications/io.grittech.gritphoto.desktop ${STAGEDIR}${PREFIX}/share/applications/

post-install:
	cd ${STAGEDIR}${PREFIX} && ${FIND} -s lib/gritphoto -type f >> ${TMPPLIST}

.include <bsd.port.mk>
