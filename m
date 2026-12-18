Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607332;
	b=Tzty2IfIIW1/G7fvykrmo8zHJVPlAiUdVMqzZX23jsXEMIzvZoJpYO0uC5o2f8Zj+NnT
	 twDoiTJ/Bc1s11a3bY2Oz3AYDyYcha3j8zUztPRc4iFduDVVoMj5FU8sfzqIA/HuKSHSo
	 PiO9t0pE1mzHYRgo7Vn6s/r+3P79lckDtlAkQ41H2y3o+QBLm7MkT9E6cxYEKAVE2V8me
	 3wqSLwqZNp8/kK6diWdXVB9X4sGR1//AP20rA3ZQr49PnSHd9W6A8EYz3iF7fdYGVks+W
	 xrRqHSd9w32WME3/OZ0uir4D/cEVwtttf2PoUb30Mwk4SZSqg3bw/HaUKF4kxt0vsRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607332;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JPRgsgJzCjTq3rpExM3xjyMi7uZcEClfc+voB+z5wag=;
	b=HQQ7xI8NSxIT7HZnJqQCtFEDuvP62gTCENdD0dAhbMEGLp9voUGqxL45Wm7SlcMyeWd3
	 Fa450iEzP5Ex9LnPtc6cU/HrIR0n6Ux7e5svt9cGyZbBDcZpziVDAgdkyNAUEbn0BW1rN
	 B+dWthQbAipAPReASNWCDnd93NBguxrQMJZ0zooWZn2B+e6jQAn37odyyNdC0U+TRVmqa
	 oPZwXGwCkY1+ym7QFKkyHaroulR74cpvGscx50Qqc8Lj3oYwhTClYro8KrYNNz1NmveLa
	 hZSvinP1njec1wlqitiN/sMfLG6k965/ihsN1Mr+aMbWimCbV/pmJvHqaymvQOZaXzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJlkcNWb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC773606A690;
	Fri, 18 Dec 2026 15:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJlkcNWb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607332;
	b=gSomHq2dNRCn0otYnPjWB1HoOot2ivYzw1V7SNUNgA/ZpwNzHiOkelU547PKrWDRELIz
	 torIQwIdg/G/Y0Yt2IthGau70Frl2bB9XDfjBlWUt7a2B6Wl4OsTp7o6/T9UoLv+R5WGn
	 gbyPIJZJBufMyvKP4VRwy2Jf99jY6cCmPVjs0DnKr82yyfpnbxF5HNz63pnRN/u+h+7YL
	 IKj9csX0HeG/ZxhYWxllCK5nk24p1I0B3ALE3S2ZqjFdb5/p58AE+S9rNDKc/+Ip0ujJA
	 uQ2iCQREKSNIPDPq+JDbsh/ilEstG1KKTx/saAd/eEvOmZuizik+y4PWMp7BGa1v5dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607332;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JPRgsgJzCjTq3rpExM3xjyMi7uZcEClfc+voB+z5wag=;
	b=YBVCwjayYHo+F2xoM5OxtSwGRpSJd0GcJLPW8nKn+HN6S4Gk5suCFHO0Zq6fA0ryXOqP
	 Sil7iMd+KBLlVpj8N5n5qsHcd3rZWbGK9hEpoOU3Ll8RI9F4pZ+iH3kA4DqJc9z4FuXHT
	 UgeMKRJvjrEBYFi0+Lr0gq/F5OBTrL0Kz1++faJ4jZi40cpPN5JFeUMYytj4VKd01a3Ml
	 lAV9YlEjKtUoKv+BRYBYxQjn3sKlKjJY0cygbyanavorQHAKscqWOvu8WIetWrLtrnyDo
	 ILy+NSWWvIBkG/qHIyPfPMhOaeONSQKgsB0DA/dcgoWelfTsUulv4qg0bLu9LwXvMfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E14901F000DD;
	Fri, 18 Dec 2026 15:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607332;
	bh=JPRgsgJzCjTq3rpExM3xjyMi7uZcEClfc+voB+z5wag=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EJlkcNWb57YOD9/I+TW2eoRWs+j1SaPzSYG9XShndSklvesKiB1tiIeaPZ4N+vrU5
	 q2d4UCFKir9DSjJU0sT6FWBQ4hcz7zJmwxeWWR0H8EFB2p6ZZJai/wt+HoQlkvKtZy
	 XboPCrdASNm8Dkxy/xn3JiPT88bb+7m3BadR6pfYs8X+JQoeP8Jv1igNH9eY/tQnlH
	 R/maQ27Ziwmu4niF53scnSKMVWO8z1kjwGJ1eWQsmSBYbCSVxXzs7HInNsnEAz5MNq
	 bguQc5VjMWxgmQeljnky1kwE+yLhF/BveAkQkaxuJehPsZsgBlvEAENMoZSQxnJYbo
	 KUZAhwNL51pGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E46055373;
	Fri, 18 Dec 2026 15:22:11 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:22:11 +0000
Subject: [PATCH] drm/exynos: Remove conflicting framebuffers before
 registering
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
Message-Id: <20261218-drm-exynos-aperture-remove-v1-1-f8a2977016e8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBAF0KuQWTuJLcSIVzEuKP3VmtCSGSAYw
 t0tunybt5FCIpRu1UaCJWrMqcCcKupfXXqCoy8me7YXY82VvQyM9ZOycjdCplnAgiEv4ADfWNe
 6OtQtlWAUhLj+8vvjb53dG/10jLTvXwlYdKV+AAAA
X-Change-ID: 20261218-drm-exynos-aperture-remove-fed42b9b3f39
To: sw0312.kim@samsung.com, airlied@gmail.com, inki.dae@samsung.com, 
 kyungmin.park@samsung.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 peter.griffin@linaro.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607330; l=1625;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=8VNcD9QwrC336GTTCdGVPlfk1CSKIOOX9Ns6aHfabCo=;
 b=iuklaBaVP84gs/18jf77IfwfQ6XHG4p0HuRdG/w15SQoiHNQkSJrsiFeShO6V1Ue76ozR+nq6
 IIiKoqI9ZAuBwStqMvjhwZao3tsVe9hmQ9yPzQrn4IHgT4sZRKeQ1yw
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

When booting an Exynos platform with a bootloader-provided framebuffer
(e.g. simpledrm via simple-framebuffer), exynos_drm_bind() currently
registers its DRM device without removing conflicting firmware
framebuffers, leaving two DRM devices claiming the display.

Call aperture_remove_all_conflicting_devices() after all components have
bound and before drm_dev_register(), matching other platform DRM drivers
such as mediatek and sun4i.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
drm/exynos: Remove conflicting framebuffers before registering
---
 drivers/gpu/drm/exynos/exynos_drm_drv.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.c b/drivers/gpu/drm/exynos/exynos_drm_drv.c
index 9ee3008..2a4b889 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_drv.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_drv.c
@@ -7,6 +7,7 @@
  *	Seung-Woo Kim <sw0312.kim@samsung.com>
  */
 
+#include <linux/aperture.h>
 #include <linux/component.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
@@ -282,6 +283,10 @@ static int exynos_drm_bind(struct device *dev)
 	/* init kms poll for handling hpd */
 	drm_kms_helper_poll_init(drm);
 
+	ret = aperture_remove_all_conflicting_devices(exynos_drm_driver.name);
+	if (ret)
+		goto err_cleanup_poll;
+
 	/* register the DRM device */
 	ret = drm_dev_register(drm, 0);
 	if (ret < 0)

---
base-commit: 09f8bfc748cc3f22440df4af1d1ac8f6533d89ad
change-id: 20261218-drm-exynos-aperture-remove-fed42b9b3f39

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


