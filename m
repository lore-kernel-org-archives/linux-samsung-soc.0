Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285702;
	b=pfoTZ1te+IcdN7KHVBOrAGIXkyw251QSSgQFnAMlWev9LjCEMh0U/fe8VqboSdYG7L07
	 Fmc2wzE/vhLLjRCFdkk9FQqSkfUTQKtiLOEHun2RSyh6Ye+5M+BrfqRB6Vw9yqvh2dmwk
	 P84TK+WazfUXVIdnN8EIEhchNTUdW8x5cDqDHMWIWmuuMDASZMrShQKhzhvGTftgMoMJ8
	 rbPq/60ZOClQrpGkbQANUWMpGpoS4gmqoSuR9/naNg57uzI5KVLURoVNn5PH44fpMCAmv
	 sl+Tm3R/kXQTKwUKloizz9iI/WS6jhZYLelr8hGSRwQUthFuh7pS6QIzhmk0wzMFWRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285702;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xGIpUebGFHBYwivAYF4fcw1iqreqksyXp/fVyRAqt60=;
	b=jy6/x9KksXWTntnGXCsIFjJgDcMtelELlXGI0tLlmQ3DHiIP7X5c7dx1rCBv6C/YFPE/
	 3lGukCZXnVF0XtIsTjJvwH95vi5zCe8XK1mMc03crbMAKjkXXhrtGvf8S6U+Xk+L3vN3k
	 JgvASQCp/tpXqm5jAOI+6J4nd7e9m/9g/VEseN4r1F9zPbGbJvlPm6vCpAKycUn7odbLm
	 62UjzmQBA+m21uYx8VqWIAtGYVeWpEuPMkY2AdW9IXUDEUTZhKfiX84YYYNPI+ISHWd93
	 3ZXPRCWHB+gIe+WYEnbu6OdAir9Z8Qo7l7dNekC3kXK2gMXP34oZy6YEOTmcWk8Tn2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JynVKda2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268DB606A31A;
	Sat, 26 Dec 2026 11:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JynVKda2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285702;
	b=nt9pG0QwwZmSC8k3AYwl9ogdfhFHZCDNFX8F4ylGzRamXdwvk8qWvJSMjFuelU/FMNSj
	 tuAsAZhngtWnQuaa/ns3mi/Fz1cfCXHHMsOM1CkifUxuUIp9QUCk7LYoDfnYH4aMbTdbl
	 au7maKy+RJh13DOwJUGiVUVMyxF/w4q43kB+8lkQs4rovGCHFCNMNp3rLXtCUngedZblJ
	 bOd4wWlejdRzV0VaimKsLV/dSVwBJlFO8jE28gAkEVVcEajGG3tGT8ghoVg6uFa2XwzGH
	 2+v39WxtC6JxjYQjPPL1yNuGJ1GGMqgYLP8e+jW8QK5NhvPTPc4pnzI7NW3rk+eIcWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285702;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xGIpUebGFHBYwivAYF4fcw1iqreqksyXp/fVyRAqt60=;
	b=FOYTL+3/7BknPaMhgVRn9D6B6EUvbryDS4KVYo5sQyfqHOtqvKMwwydWsIH9jIxkqVNc
	 Ys7NdRjZBZg57NkkmbmGvOVLLwK33gG/t/gHymPrVcQ3Pd/vhXgiX81ykjpERynUUDza7
	 1OnoQLH5xoXsvkT/FxZgfh22PyL0nn9IEzg/KndhfSAYYfP3Im5jDRIqMg56gRPhIV4Xq
	 bPaKunW/Azth8ww9WY2A57P6Fc9mRtnPXQfeMWm+e5xor8XdhsWg5BIQGh9VOCwhtifc0
	 OGoKEdmt3/ZP/veJ5fW95fG2qyyHqqbZmFtP/Go8ZH7rO/ykXZFIRjdl0M4QZF1NXsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 883791F000DA;
	Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285702;
	bh=xGIpUebGFHBYwivAYF4fcw1iqreqksyXp/fVyRAqt60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JynVKda2m/6XtBMmQ+7CVviD/qfWL0U6su71NYbFl8KGdtsP0Q+hi9HoT44tLq8Qn
	 ZZaU3N2/qtY2eTRfz3t4AW1a9C4yXZd/3AiXvynk3IOjnEGW3roMsYRG4FzV1lL3st
	 2gXqwYFdR8gzBaAIgV1qPrTkgM/76D0PdBDSFaTsJbO45QuA6IJ51zn54+3MUFVLBD
	 b52reFOqKBxVRcgnXcH6RNR1R/MFFJqLtip+jYmk5h6TNKFIR4AAaQZLnqdOy4z93b
	 /KR7j2Rsk2JtQD4YdG46Munevm7S+7TrK7Gt7ku78aYg3b4hl/gPNuEdh2O2xVqwzi
	 tIf9rZEYtrOaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1493657C29;
	Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:20 +0000
Subject: [PATCH 1/2] drm/exynos: fimd: Fix teardown ordering in
 fimd_remove()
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
Message-Id: <20261226-drm-exynos-fimd-fixes-v1-1-0926487bf05e@gmail.com>
References: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
In-Reply-To: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
To: sw0312.kim@samsung.com, krzk@kernel.org, simona@ffwll.ch, 
 airlied@gmail.com, inki.dae@samsung.com, alim.akhtar@samsung.com
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285699; l=1236;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=LMVGyQraX3+4O3C5f5Vu/JaBPfkalL6wLTTz3txWnBk=;
 b=V+O8XDwnZ4YvX7mzuY/c6TnTKWkc4sylbziaIBA2OEur7CljllGqYJYyy0diHAt1FsxrCk/Gt
 N8etUnBF13UCYL9vGXYBS66oXH/3IvzE7AU5osPjr/dSQVcqCvr/Ju/
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

fimd_remove() calls pm_runtime_disable() before component_del(), which
fails to invert fimd_probe() (pm_runtime_enable() followed by
component_add()).

component_del() invokes exynos_drm_unbind() ->
drm_atomic_helper_shutdown() -> fimd_atomic_disable(), which calls
pm_runtime_put_sync() (and fimd_dp_clock_enable() may call
pm_runtime_resume_and_get()/pm_runtime_put()). Running those after
pm_runtime_disable() leaves runtime PM and clocks inconsistent on
removal.

Call component_del() before pm_runtime_disable().

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 60af868..1b05dc3 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1292,9 +1292,9 @@ err_disable_pm_runtime:
 
 static void fimd_remove(struct platform_device *pdev)
 {
-	pm_runtime_disable(&pdev->dev);
-
 	component_del(&pdev->dev, &fimd_component_ops);
+
+	pm_runtime_disable(&pdev->dev);
 }
 
 static int exynos_fimd_suspend(struct device *dev)

-- 
2.98.0


