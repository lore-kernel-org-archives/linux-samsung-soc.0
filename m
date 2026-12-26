Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285683;
	b=wr1tFbNP1RBotJ5gMeIBvIvkdSZpukZz5xF1pEK1S5lUh8+VChVn+xursuhNuJQXaOvg
	 gNNkFNdxg5aqbVRKLcLHhU71E53r7KS2qV+pc8ORD4Ll/CED0aAMLylVFH0trXE4l8Gmn
	 NTc2BpAYXZrsM27mQ1o4u/POmLZhu5wiq9Lnk+brpr6ECNah0+ATDu2YZNVezx4lS2fgb
	 kHsGK6B61M2USTkwxmYnln4t5CsMfkhJFtHoDD5ME/0FItmjSx5ulMvau31MRGUUtgcg3
	 wqfl9vq+RJdyoFARagnCfi6hw3Phjqxx4uFHih0ku/DvL3pVZcdOgmyOzvFRoz/2CTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285683;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I+6yUa9RuNBCHOzDRw2tFOo1odGuwO4VzLihIQSHVWs=;
	b=kUAx1Z8Df0noaAOmSIzA75zV2VelNCdo/3uZp1aMZUIgNL/jPmsY+H/zWM7v0cK4ccrw
	 kBk+WG5qLaYvzriEAwaK4b/rAL6WEjxPf0h2ZiaxA6yPhJUlVh2FDfQM18NGc9wY32yZp
	 QYu9qjIuXh2+ok7Ano99/kXy/OQcCbPI9B1X1nDyXyatj+5oPSNuBYUp5KHwSRKrulV91
	 Uml1SlZKZkhPegt3gi4blBGmjX+hI0NuYuHDF4m/BV6Ooqbhh7XcABpiDHLgP1oJyFQ5C
	 HBn1kn2gynvxR+yEqvTl9Ck0lElUfu3Ic12OLiVHytgScBCB+ry3NiuEUznINq2Lzug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ok1Sd/EG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A64B606A334;
	Sat, 26 Dec 2026 11:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok1Sd/EG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285683;
	b=NZJcI/au6GBuIfLDbnOBgvPx2LixsaEcfOmp/3Jn/ni1ra2pDGG/sEux1QIGl5XeeJLA
	 cRGbs/URvSZCZaEpocYx+nwJzAPDke0dUIMKoPIR3/SSfnS5weHclPD5iTiFMOMV2J5CK
	 RzDN1V0RXrqyDdc6blXAqcBP5jcPwsgT7573FRG0tiCGCCxCCYuUJnyC1vVgR/1hIWr2G
	 VBO4RHMolV3tmj3ny4BeYcUPun7eULe8qmUhf71Zf7dIT497N9+aemyjsuK+/xce3GjaB
	 tAP846zmeguCBvb4ldIaMf5f69AheDwwB+fEcsefiYvvfakqx9D2iuci/DwOdRiZXEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285683;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I+6yUa9RuNBCHOzDRw2tFOo1odGuwO4VzLihIQSHVWs=;
	b=Q3mqj6hOmpYKFjnkoX3pkHUYPm5SKgBklDY18qBrcoadN9CElsNJESrHpYeolTGbEX8m
	 sdMp4rUIgPl6UN3GC0Fgtz9cRiXGXnnQGqjSD7MqbFy0r/hTsHT+xsFSfNDncbGlEjV7a
	 d4B5727uT+bT6iy86yDcn4Mm3coO/2O+3xiwjqdg2l6KS836tBnayOLYKW5SUv3rMcZdm
	 Jc4Qh4bJpI8S4+b1EhmnL0286nae+YKhwDxIREBEjwAAVJd6Wt9jTcgMEa6wcyolwoTPd
	 iPKI153j+ZooIXnh706NPJ/kxYhh6OwqECnEqq6eJIRjehsplsM0Gh1P2a+v+xC+2cQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C31781F00936;
	Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285683;
	bh=I+6yUa9RuNBCHOzDRw2tFOo1odGuwO4VzLihIQSHVWs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ok1Sd/EGAqy2U5PI/2FpMxKNSiFL52zp/RvSyA/fYpTzFNbf6sKZmSucdPR1++bzc
	 bw+XU6xolF1RZIow29uhIcSGErsz5I6B2b0FinyjRZ0KjWYjl6IrhGv8e+6CIkbAsg
	 CLfl17aFjhGcTeCXkZscOq0722JIuhtqq7TIZsSbIKgGHZE/sAaoRdX6dIZmTlaILg
	 J4Hk5lhM6ov8/sj0LMooqnU5qZ/oIrnd4FqZtBAvEYaiivgHw8/g8EjvVQCQSIwzBW
	 oU+Go3i9NBpoFBDWDbeQCWNLBkG78XD0pvnOCtxAC8Yd38vF0WlwHQVrux6YYJ2EyE
	 E2LMax9+zionQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FDB057C29;
	Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:02 +0000
Subject: [PATCH 3/3] drm/exynos: dpi: Clean up encoder on possible_crtcs
 failure
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-decon7-fixes-v1-3-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
To: sw0312.kim@samsung.com, alim.akhtar@samsung.com, inki.dae@samsung.com, 
 airlied@gmail.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285679; l=1268;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=TCdakzMC4trH2bewvdoD/ZmfoUMS+jNNT26V0Q29nyk=;
 b=UEoXPaRP8vlf0HVbtVEAgBqQg8+8qWiY1TTq56GBmyhbNdSfQ6RdRpU3SqwI3HjzohRY/A6u4
 qOJ+qBFpE/UDGrg+xSkvq8sFiMx7QaLn+ZRfgarfsTIy4U9CDcngi8W
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

In exynos_dpi_bind(), if exynos_drm_set_possible_crtcs() fails after
drm_encoder_init() succeeds, exynos_dpi_bind() returns the error
without calling drm_encoder_cleanup(). If a caller ignores the return
value (as fimd_bind() currently does), the encoder stays registered
with possible_crtcs == 0 and no connector until DRM teardown.

Match the exynos_dpi_create_connector() error path immediately below by
calling drm_encoder_cleanup(encoder) before returning.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index 53b012a..618bc98 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -208,8 +208,10 @@ int exynos_dpi_bind(struct drm_device *dev, struct drm_encoder *encoder)
 	drm_encoder_helper_add(encoder, &exynos_dpi_encoder_helper_funcs);
 
 	ret = exynos_drm_set_possible_crtcs(encoder, EXYNOS_DISPLAY_TYPE_LCD);
-	if (ret < 0)
+	if (ret < 0) {
+		drm_encoder_cleanup(encoder);
 		return ret;
+	}
 
 	ret = exynos_dpi_create_connector(encoder);
 	if (ret) {

-- 
2.98.0


