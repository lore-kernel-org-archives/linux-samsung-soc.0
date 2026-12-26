Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285711;
	b=QJu7urF3KgfZBnqp1NjT2eYc+ejsuKDQW1rocuUyMHYMuHEk8q0kPtjDIZTdLoKne+Fg
	 FXoNVRTUZNZaw7m8rEMEuB8ciB5kBLOmmqD+pECwYh9Cni5E2abt1QYXpuE9WUYJaAKcp
	 eKg4YzyEo+KZTgXz1BI3GFCOfem/9kmLZyI5zZzXpE3Djr+UGquUaFcXN8Y+J1RHQiNE2
	 bsnPoYzqnCGNy3Cv7tRJfsPVdL2/QETCy8OZz3Wx1oQhqG7vMuKbPIt2NeCpfECfSYa/r
	 zr6/WlBIveuf0xm0fuDH70SzIjITXcsvVmSOBKIADLLntYa2KHm0yncqqa0yisHDcyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+0ftMNcnd3YDKoqN8kuGx9NN6KudQuACZNnWcxCYXCY=;
	b=mfgBPFfTRCvEEM1q7Xmx696aVn6McmzOWN3zyBAKIWt7b/j/tEvXwfn/atKBTHLyd/Qf
	 Wu4K7asA2O8o3SYfubVAxJcOnQ1T1GSBuHcZUiOEFSVKSp9+FfTMBy7kzWPy7euXKJ0IH
	 vopd/LS187lW22sx3eF0lItm+edDvAjgMLPDn+pgIfT+/Vy+7qFeg4wimduVURfgz73Uy
	 KUcZ3Z3I7pOPaC/9O/uNlrKZzgO4kN1cOEx8eNv+C7JJr8ca0GRL4yyj4IkYpe69EBRCq
	 t65pmTvT4eMHXJrZKpznRr8TDIq8DCPRqNWZSE6cPNOpq4qHeYz2OPlpHnpIQYpFDFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O57oqTId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B5E606A32C;
	Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O57oqTId
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285711;
	b=Atb3D+hrXmJDBSbl3HimjfvfQdc5qhFzr9ghe/IO5hGwJeoiriDxbkOBqywrMlnYOxr+
	 Ou3lKmmsvsMjtwQy06ziwXHmVOZKEIM2bRhKA9GEFYDqdxbBn2nIiRNj7W2ozUoYzVhsH
	 SXEUsm+Q7bEqeq7TMNN5JsRS91G5/HVcNRbE24MVn8+wlszZ6C2mVKiSMV9yI+9sMkhKf
	 Fwwe6RTEfkNJjuXJl9lXpOh2A9Sdr6U0Bu6m+bokwv5g2lwPQuezN8lhpZhhoE9pwDnog
	 7xvZDD3D74YB/rtB2a3/cKPX9alIz01DAOz0i3/KIYFJa6cxb2HOmYOWdHImXzASHEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+0ftMNcnd3YDKoqN8kuGx9NN6KudQuACZNnWcxCYXCY=;
	b=dwVd7x4vWVK6OgDkfrkUPmqopa22baSjBHbotI+8zk4tv81jheWmlWFnSzI6eGnBMPVd
	 9WgCnEdnmn1xAn594x4DRPYCMLKpimFQpkwxDPtHP9JiTUsB0x3pqClttXEfRqbzxggT2
	 ZmwoaksVWJOYt0JMbGumgTLItOFiGwHJkCIlyniT/6lODOtPLPz306rXTLqATm1FYpF3o
	 6aFjL2yEeRZNBZhEE5Tr2MKrH7lT2wgJrt/YSqb3PVL1QnemN4DjfDX1evH9+pg/zZzl6
	 YpdIdU/RM+MYEHxUOkJmIUcmNgqn/XOmr6fUAhR4RwuEmTfABBhPX1nGqs9Ix6IvgnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BB1F1F000E4;
	Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285711;
	bh=+0ftMNcnd3YDKoqN8kuGx9NN6KudQuACZNnWcxCYXCY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O57oqTIdWvbMdg9JLqJrFnncNm2UG6DTage8s3DNScUpfkuxuyZrLMUj1TMRuLFXj
	 g8zRwF2tNMWpWsRCPc0oqehToT2TIoyTgykcOcxO1I10F4wW8zACRg1b8rxswhZRN+
	 kxW63MhcidXeK6rk8XWsAraXOF42A+/0xzyira/qu+wOHw5SJmLJLOkEya8vVV5AXL
	 6a3Z6gh/6vkJsL9QvuxT6wJ25wG9XqVPJm3fuQk/QvfGLuZa1vHMweSBJpaD5zq6Uu
	 SX4u0bRIFZmhtrvrOPxlfkZ9DZosYs1KhevXRMN5nL2eHoHVGFizJD5Ql7NLoTmWB8
	 6LJytMA+n4u+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BEA157C3C;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:30 +0000
Subject: [PATCH 2/2] drm/exynos: dpi: Tie panel reference lifetime to
 device probe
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
Message-Id: <20261226-drm-exynos-dpi-lifecycle-v1-2-caa6323f5202@gmail.com>
References: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
In-Reply-To: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
To: sw0312.kim@samsung.com, krzk@kernel.org, inki.dae@samsung.com, 
 airlied@gmail.com, simona@ffwll.ch, alim.akhtar@samsung.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285709; l=2315;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=c5g5XCVPJR7MX9CFjGaYn0cHqhcZpAo39GZIlsgT7UI=;
 b=70KrC9wOL4eIrGR+9D9esb+qCbuctsSG0II8Z9lvosPfGj2j9cub/MkrWQB9yJccuHZgT3fOA
 umswjb+QGh2Bi/blfzBypqbHxMEOwU8T8altD1lugmg8kC1ehTyc8f0
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

exynos_dpi_probe() acquires a panel reference via of_drm_find_panel()
(which calls drm_panel_get()), but releases it in exynos_dpi_remove(),
which is called from fimd_unbind() and decon_unbind() rather than the
platform driver's remove path.

This lifetime mismatch causes two bugs:
1. If component_add() fails or the device is removed without binding,
   exynos_dpi_remove() never runs and the panel reference leaks.
2. If the component unbinds and later rebinds while the device stays
   probed, exynos_dpi_remove() drops the reference without clearing
   ctx->panel, leaving a dangling pointer and causing a double-put on
   the next unbind.

Register a kCFI-safe devm action in exynos_dpi_probe() to release
ctx->panel on device teardown (or probe failure) and drop the
drm_panel_put() call from exynos_dpi_remove(). Include <linux/device.h>
for devm_add_action_or_reset().

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index a489322..b8853cb 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -7,6 +7,7 @@
  * Contacts: Andrzej Hajda <a.hajda@samsung.com>
 */
 
+#include <linux/device.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/regulator/consumer.h>
@@ -222,6 +223,11 @@ int exynos_dpi_bind(struct drm_device *dev, struct drm_encoder *encoder)
 	return 0;
 }
 
+static void exynos_dpi_panel_put(void *data)
+{
+	drm_panel_put(data);
+}
+
 struct drm_encoder *exynos_dpi_probe(struct device *dev)
 {
 	struct exynos_dpi *ctx;
@@ -246,6 +252,11 @@ struct drm_encoder *exynos_dpi_probe(struct device *dev)
 		ctx->panel_node = NULL;
 		if (IS_ERR(ctx->panel))
 			return ERR_CAST(ctx->panel);
+
+		ret = devm_add_action_or_reset(dev, exynos_dpi_panel_put,
+					       ctx->panel);
+		if (ret)
+			return ERR_PTR(ret);
 	}
 
 	return &ctx->encoder;
@@ -257,8 +268,5 @@ int exynos_dpi_remove(struct drm_encoder *encoder)
 
 	exynos_dpi_disable(&ctx->encoder);
 
-	if (ctx->panel)
-		drm_panel_put(ctx->panel);
-
 	return 0;
 }

-- 
2.98.0


