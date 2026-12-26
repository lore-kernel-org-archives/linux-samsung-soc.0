Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285682;
	b=mqoDm8zWUzmFYnbmHcvGb1JXsOUO85D6ZAQF+nBvoMC6qA+gZvsKshCp9yptlnyQHA/p
	 MEfP2BPF/ZdXUgtCKKSW6t+fvJHJ1iIHSM2bdsYUGQlHhD9oIWG87lrV1OufZg5MOE9Qt
	 ILOL/1wI0IA4z4EaKHWCdk+fLlY9eQfWo1hAcla9IBg0x/5lv1I5UlMB5E/EMwOlFf8wk
	 8NuG9GSnmq5EdItSi4hlgueGIIuABK/dzuV8eacMOFebGm06qkuEQMhZ79x0qKgh1kjk0
	 sGOH1PC+8kEW0IxWZ0/M0CER0RfsnaewqeYqBsqeYSqd5KXxlxxcVzGRjXIZ6g8+hPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285682;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lPU2QS3zGCZbS3LzojWyMKIpXVjojq7nGiwi1leqXy8=;
	b=JDEWXwbqiyx2JKg3PerEf5mN8c1ieQgoG3Dkk6O87TsIxHqoPS4eQERwAHfvC0QHKTPV
	 hMwr2JgDYLYKno3FR3dZRhRIkkYHJsxhVOSFGOtmVixfkXKrErAOiSSFY+Zh26D2KqcuP
	 nmV94qs3NRmz2UXeuMoc79pSD12rH1qGkX7KAkNgV/qMjY/U714H9hI4i2lAHognAefwV
	 6HNUEPJAQlx3TJdibxEYQ+EGnrdYSkQbkKuDH7X201Rov5hbSsgSDJHL4A/7VcK4Zzh1T
	 v/DTxEGJd3853n7/wrsjzh071TY80RAclUrTdcK5ByGVI5R9dTpOY+kt3In8h9Yqm5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHwBZXBN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9502A606A31A;
	Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHwBZXBN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285682;
	b=aPoZiYObUJC912LoTUK1dL4RrLu0J+NsshnJHJmHwaQPz9Lv8tfSvDM0rQ0+0cDUh7p1
	 YX4Xk/3XIskPVGGmlqUNyg1yB4ZrOSDYzO1Z0VzBQXd3S5ZPfRw3UiKRtw5DO00IGLCrt
	 TiQxmue+1PAREGD/nZeqYmR2Vyhkmtwvr5XjXIJn44KeGHZSRJUTb/px3ubCE3vtTlmf8
	 NSD68WhktUhL7MR7dwfwuOMtQBwDXCmGLRqJT9MJZOUn3qt9QV1exOQColD+d7B9+Qopr
	 QQcBm2liqoD/XM+srFyJpwI0NwJWi0q/dckqeoSjJyVVzqHKY4MbAbCrg/HoIs5nytA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285682;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lPU2QS3zGCZbS3LzojWyMKIpXVjojq7nGiwi1leqXy8=;
	b=mdU3EymGMq9BkG9gX6+/Tm1v2Sp1m1xXubbj8aBrWrPJ1nd1MLhBlo/0Eq5AkUepQcgw
	 CM1iND/OM5DLB7va9K9h62CUQx9d/ZngfwBmvgkXGRhCX2lZ1/woVsVlbhdM1Vynu7ZKg
	 SyfJUpqu8s8QOb8/CBTygFDwDeU2NnZYFlje8FvueLQZ4TYPJMlWJsNzg1+Yo7NzH+vP4
	 Qa9T0YJDFbuWIG776aJSh0CfvOj7OPueVsp9sHD8dytke9eojMxCTkGzYAa+09o34XMWd
	 Lt3Hhj+V4G+f0TxrP/WXz2BRMSVfISwMpbM3q2k3AtTSrrttiBkOLnwTwMcRRTVRIZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC0EF1F000DA;
	Sat, 26 Dec 2026 11:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285682;
	bh=lPU2QS3zGCZbS3LzojWyMKIpXVjojq7nGiwi1leqXy8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cHwBZXBN9Kx7K2N8ty9kLSGs4j6JR1PhfS32lZvyu7JgR5MDB8EBE7D29J7kBL8fr
	 KWhye/db4FhZ8733Gz7tzi1A6hZzGaTSh6+70ZE2Rkqqv5QjQCntL+VqSJka557azH
	 nPd62cZOJLx7sn4XmrmRPVZhkoD6pH+4WAZsGOaDGCCZEO0bpDXX4/ZRcERzIVyhYZ
	 YEh1PqmZFM1MfIN+muIxnosuurjD5L4ztCHnO8wqaWfG1bt2IDXKPsTBrkW/ocG7D3
	 GthK7g+3lQR+YL4Eem/YSEL9ysrte6/il7F7FRUKcukyyMxKgDtj0WNZdfJa06FnAA
	 zxiwQ0wf3ho6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 783DF57C11;
	Sat, 26 Dec 2026 11:48:01 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/3] drm/exynos: Fix decon7 teardown and bind error
 handling
Date: Sat, 26 Dec 2026 11:47:59 +0000
Message-Id: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw7CIBREf6W5a0laQCD9FdMFj4tiUlCgpqbpv
 4vW5cnMmdmgYA5YYOw2yPgKJaTYYDh1YG86XpEE1xhoT8VAqSAuzwTXd0yFOLQpSuLDioVw5pk
 UymhmFTT7kfEXNPkyHVwWc0dbv3P/Rsbn0i7rUQOjCxKb5jnUsestNVailF5p3r7PTjjNpO65a
 uRROscNUg7Tvn8A3EfcU8cAAAA=
X-Change-ID: 20261226-drm-exynos-decon7-fixes-43f3768ba3c8
To: sw0312.kim@samsung.com, alim.akhtar@samsung.com, inki.dae@samsung.com, 
 airlied@gmail.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285679; l=1405;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Y0AOhbCFcGNx7WvQ4yw+p9oRUasy8itca4C5HW5KzAs=;
 b=/8BhPgfXrVrWtzouFeoqcjj2HF82CNBtfJr/UdNdv+WUYczW4yoLPBdZsR3u+PI0QxyW6GTl4
 LMsCD6fG/NDBDyqhZD2fCurHIxeM7xNN7xulXXY6eSfb4URAyDqOHW5
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

This small 3-patch series fixes generic teardown ordering and bind error
handling bugs in the Exynos7 DECON and DPI DRM drivers:

1. Reorder decon_remove() and decon_probe() error teardown so
   component_del() runs first and the IRQ is freed via devm_free_irq()
   before disabling runtime PM and calling iounmap(ctx->regs).
2. Check exynos_dpi_bind() return value and call decon_ctx_remove(ctx)
   consistently on decon_bind() failure paths.
3. Call drm_encoder_cleanup() in exynos_dpi_bind() if
   exynos_drm_set_possible_crtcs() fails.

All patches are generic (no board-specific i80/TE/boot-fb changes).

Testing:
- Compile-tested on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror).
- Not runtime unbind/error-injection tested.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (3):
      drm/exynos: decon7: Fix teardown ordering in decon_remove()
      drm/exynos: decon7: Check exynos_dpi_bind() return and fix cleanup
      drm/exynos: dpi: Clean up encoder on possible_crtcs failure

 drivers/gpu/drm/exynos/exynos7_drm_decon.c | 31 ++++++++++++++++++++++--------
 drivers/gpu/drm/exynos/exynos_drm_dpi.c    |  4 +++-
 2 files changed, 26 insertions(+), 9 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-drm-exynos-decon7-fixes-43f3768ba3c8

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


