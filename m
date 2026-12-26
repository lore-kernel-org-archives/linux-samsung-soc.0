Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285711;
	b=Guloz02523/2UqdNvGHSEDD1xsHHPUOjU6h5+NeVcezfX/uKOvDq0nT7aT5s3KTSeyoF
	 PcdlviEDNM7NEfID5H4AxKGbJ/oBzz1rXwT69S7vO1aDCHtomL8a1fElb/ToVlljiC+4a
	 J3k6PTKKM85VTLAusLyO0oQoy6LzROIxN/ACi+aaj6KLWrxaCVAj6ywwL5Bgb/LT4mD9D
	 HrJ8XPa+f7eos/rcrkkXgYZf3v5D58lLL2Qxl+l3yKVCamVS2rmIVF5aqljLUdErBSu65
	 4/IM1JG9KBv0AiaXQ0WBSlm/cepA6vJJy30BwVpExuLBQ0IkpI8A9IuuVeoXJIPd/bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5G1pNmDsIHIyss5inFHoi3SsqH0Qyuy2oN+eOcvzJw=;
	b=AuB7D+TEZuCN2E8xb/rIyPZHalj7CVADL/IZJpQUbdbB2QUH5zO5Y22fIRP7443feREU
	 XaOcLRho4fZTZ5E4fbOIi9W09Fo49ig8p1uRTl9Nll1h+j/1zq98go2CF1fo9vstsB10K
	 1JA9OErYcUAIuaX+B+yEoIaNRijqGwHMA7/tslI0tpWVx3Ro1if1Io+Uxm045vvuV51Qd
	 +lnTYvQLJbcA1+Bg0tUeb5y/HsN9Uq4scXbBDfXKbmUIZDva5kT5sLleliI/Nn4zl28ap
	 rQl383sC0R4vGfWJEtaYbaMgxy6/WtP6S2u5WsNN0dXw75Ni0KdThdUlEYpNi/9oofw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lfl/qrpv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662C0606A31F;
	Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lfl/qrpv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285711;
	b=uQ8sDb76AtMkt57m/a6tYa/xj7qPkfw9nWomTl7PUig1BVyzfjZo1tP2+BK8o84OiY31
	 ZAhuiIMV7z57/zd6lpggstpzfv3LXTnZtjNfop23xNcVQP8+XbgOCDbjUe8AWPdrZYdK4
	 ugGzQZ7CJ9DaR7KnCRGNh+jAYUzHU6gbDG6PA70ZKNUoBnvHGNiwb6Wo/wAAi65UOu5em
	 c8RWS9Y0rFm7JUGGtWTqDfcLs4bR1trew7slExDFjX5n70Qa+UPpIidN8j1UEmpGZTx4C
	 tlWq6oSp2t+ued3Vf7sCvWJ8ayz3Ac6hR8gjuzrVDnoTrGdA0EmAZqkDmO+4knwDkJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5G1pNmDsIHIyss5inFHoi3SsqH0Qyuy2oN+eOcvzJw=;
	b=A+rqSvr27t+RzasqTzUttKkTiiR7UdLCZV3IcIfrDKF92Lu1udKFYK9a/W1tl8EQM+sK
	 UqzEEtSsK9cj8FAH9O1QdMLq9uR8aCryYDbaisvxNU61HTOm82w3rSgtf5/V0xXRtrc7a
	 VmzgC3LVEFeyLA4qBfnLOVsBmJ8V2ycn4/dX3GqvAST9J5Mf3Oi9frI0FLBCJ4yQzsKU7
	 fSpddfpterPFAJMpapK6o+KwMil9dEFW+vEd6E3WthduJO5ZXO1YyTSAXOE6eYb3jZICB
	 gqu47xfPqRz7OrLUtQ79vBRl+0a6z+eUtcALINm3udtzyLAb0Vzgkfi90xVFfDgfzwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDD3B1F000D9;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285711;
	bh=w5G1pNmDsIHIyss5inFHoi3SsqH0Qyuy2oN+eOcvzJw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Lfl/qrpvV+VvocortsmBElYcmY+cLmFK4+Mz3buQ26PKuj+1BCIYt6lW3MRcGE/HX
	 1SYEaskY8+CPG5RoaU3mjxHKzF1QHMzt4yda2t6rw65JtIiQLeH0fiDRAyl4nrSmXQ
	 6ACkzW4MKCS4LMxRh+xVz4/rKxAy4orPvBw+vo1n3DHJoFO/8CnGG/Fig0/1rrY4QU
	 3E3IMh9bpa29y3JK/GKimuzZf4w6bncfOwMaynaG80CjXhWdntuAUUWSabZfSprCoj
	 1N0ONiBokdOut18ZmLttNItAxZLkUe2cBzAPz0zHVN9NkF32Gpw2awLs9YX1IpPRI/
	 1Q+MtBE9rRbsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A9E957C3B;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:29 +0000
Subject: [PATCH 1/2] drm/exynos: dpi: Fix OF node refcount leak for
 panel_node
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
Message-Id: <20261226-drm-exynos-dpi-lifecycle-v1-1-caa6323f5202@gmail.com>
References: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
In-Reply-To: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
To: sw0312.kim@samsung.com, krzk@kernel.org, inki.dae@samsung.com, 
 airlied@gmail.com, simona@ffwll.ch, alim.akhtar@samsung.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285709; l=1334;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=XeLUVUO81gUa5OOJWm26R34jZM8TRIVvnImuWv+Dr6Y=;
 b=LWrLJEehFiVW9z4QYZVET+QD81kV80cpj/LRKPptIPD3LIVkdn0TPoPDEOyOarRMLQY6pBadv
 IpQv9Qe233KB2tBcOemUmymLLB4odxrTnC7v3Nz9EGLJN/HxyNzb3hy
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

exynos_dpi_parse_dt() acquires a reference to ctx->panel_node via
of_graph_get_remote_node(), but exynos_dpi_probe() never drops it on
any path: parse errors (-ENOMEM or of_get_videomode() failure),
of_drm_find_panel() errors (including -EPROBE_DEFER), display-timings
with a remote panel node, or normal probe success.

ctx->panel_node is never used after of_drm_find_panel(). Call
of_node_put(ctx->panel_node) on the parse-error path and immediately
after of_drm_find_panel(), clearing the pointer to NULL.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index 53b012a..a489322 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -235,12 +235,15 @@ struct drm_encoder *exynos_dpi_probe(struct device *dev)
 
 	ret = exynos_dpi_parse_dt(ctx);
 	if (ret < 0) {
+		of_node_put(ctx->panel_node);
 		devm_kfree(dev, ctx);
 		return NULL;
 	}
 
 	if (ctx->panel_node) {
 		ctx->panel = of_drm_find_panel(ctx->panel_node);
+		of_node_put(ctx->panel_node);
+		ctx->panel_node = NULL;
 		if (IS_ERR(ctx->panel))
 			return ERR_CAST(ctx->panel);
 	}

-- 
2.98.0


