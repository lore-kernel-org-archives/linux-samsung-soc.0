Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285711;
	b=E2bm2Y48YmRqSwBB81OviGFQaKvkFtR+7FcsB+05ls3Lp6+SNbD8fMcsXsahbTzB1Ura
	 xixx8ZCLw5BPlyiAsxOVpXI8kP85QPcjPLprXxiy9sqsUv2EMMCjH9ob3GwHljvDQG/3w
	 WPdnuBlqbOSjzFPEqcSY9Rn8w8a8GTHXLKWFgSfWSFRTcP/+djynhLyOkl1VRX3Bc7MQo
	 kfjvbJa6Mw7bX9kitvU3bl9moviu+rzn5zNfrD6E/DyPm0gt+ZnVdJcFVHl0N0RkLViK5
	 6FzJ1avGs6hcrP+aGIqfixfujHAKs0iF2HFl6ZeNMJZJizMIkOphkmg022wDM/tbeVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285711;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=;
	b=EWMkRTUC4955O7fcPzzL79V5geqYYQ6xBUp33kRJ/yHu4qivy69ucFbN9/TyAv9+LY50
	 SFNTJbOAhSFewFp1RdPuqrzN7OcsWmiMq0Tu7j8Ms2Ah+fxwEo0uPhUQU6e9vYb6N+qPV
	 6koEA5qdgp/G7pmxI3u0iW1Yxqyssrcq/Tg7ENdu20IVyFdj7IfACZfyyxOBjsXk3NkWd
	 IPXQjVJd9D5AlQf8qFwG29XBnlubLrw9ZSeRm4O7mZDOk3Un5wykp/r5Eje5QnoJBpULA
	 ncZEYnRZk5/EhCblNd5p5eQ6iUK6dQOXnz29gAoR+bHBJu5Ihk/XCMvqjb5lAsgFKig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtEmkhsF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFD7606A31A;
	Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtEmkhsF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285710;
	b=EEtU38vuQcbT00Q3+JKfzvhxYeWvpUvIfr7oqx/922GZ/3IAZCfi/wEhdvAd+o3q8Sor
	 dknRomb3nQyV8pcakKjG40ZmDqcjVVUrTenTuSrbz+tYFmdfU/FD+rSmAxDt0JeMo54V8
	 e04xYoVe4+cV2ohfacuwcuCJjCnTqx9JhKOe2nghPWWpGh4EexmUeYPle7E+1m6asCYOy
	 icSnlZiBR3quF6sxJyF8ZfITxnePLZdXYctayrHlwHxE9ECSYB4WbLvle5RFRNy16MMY5
	 Piz/f65O9vHDWue2G/Zk4v6h0HVEAhJRW7K7glGhzfUyOSb+l23prr3lsdrfSnCnhbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285710;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=;
	b=M7OMup0rdDcNJdk+RfnkAMVVqSPCkwiyxUbaHq8veL2W2QDdckKVhOpFCB9YvNyZ84to
	 3wEijiXdy2nIUlaQQhkFzTEePJQ3BORM5ru593LScRd4VoLJk2b+b82vQeZTBg6kxLJsw
	 rnHUzUiJZCopsKTpREAQn2PMG/QS8vQOPIoCEW7oPpIw/s/Mm2qzZSCiO987u+kC6zFd1
	 oNmNKkVVNZdfCIUL3sbNXEy8kTZ8w1LtBRkvUzBBvswi9MVEeMdjYGjhqlRYP1NICUcCh
	 fLQTI0IoHOdGrxI6CZ9cq5Urwist+azK+uCmB7vB6e+ZdYhbYooCP5an+lc3CUwnctQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75E061F000DA;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285710;
	bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WtEmkhsF5He2utAyVBIyCYBjPF50Z7u3bcQ3m9zromGIhawpKAiKoc9hSoAHFql+u
	 YsCakCz1M3DSrpFI+Y2bXz55DTWrZ5UYDN+qrIXEghhSRc3nkaqBtSEa83RLPf10Hn
	 WUM7trTG7gkM5rm9o8znbwxohxgCCgKIMqWeHC04lLN1Y7OqnUNlQCT8VtgBC91Bwv
	 AK6evcLA7za6CiPUgT7F5SGT5UGBE7+gMhVnaDW6PCwt9iXsESYycRuWhR/cwLKWWn
	 sgUtJ6PpYdGjZ7ajfdx63x3cn6+fycdrt4Klm1uAqZiw+tYvFZlZCvKTBgO267dcDR
	 apgQuWTRXgL7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 019EA57BE6;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/exynos: dpi: Fix panel_node leak and panel ref
 lifetime
Date: Sat, 26 Dec 2026 11:48:28 +0000
Message-Id: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NWw6CMBQFt0Lut01oKS1hK4aPPm71Gh7agoEQ9
 m4VPyeZM2eHhJEwQVvsEPFNiaYxA78U4O5mvCEjnxlEKRQXQjEfB4brNk6J+SexngK6zfXIGsE
 rJW3NVR0gz58RA62/9LU7OS32gW7+9v5GxNeSP+dTA2sSMjcNA81tUTphnUatQ2NkPq+98qbSp
 pRNpoDae2lRSOiO4wPt0if/yAAAAA==
X-Change-ID: 20261226-drm-exynos-dpi-lifecycle-821364b5165f
To: sw0312.kim@samsung.com, krzk@kernel.org, inki.dae@samsung.com, 
 airlied@gmail.com, simona@ffwll.ch, alim.akhtar@samsung.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285709; l=963;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=28sCn+u/91Ec5vi1pZdJEMJX0pr2coOmGi7F2yFX9yE=;
 b=iqhS8GXDI6iIwYGAbp+Ye0+DP7TMXTSxmwOVx5nMfETkLC4eXTQvn5sL4Ncemun6IA7AZL3E1
 b+oRP00RQ4xCTSBt5H2mTkXupXf/uCGBst6v0XD/Ds7yDoP1xrv7DS9
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Two resource-lifetime fixes in drivers/gpu/drm/exynos/exynos_drm_dpi.c:

1. Release ctx->panel_node with of_node_put() on all exit paths of
   exynos_dpi_probe().
2. Tie the ctx->panel reference acquired in exynos_dpi_probe() to the
   device lifetime via devm_add_action_or_reset() instead of releasing
   it during component unbind in exynos_dpi_remove().

Testing:
- Compile-tested only on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror).

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      drm/exynos: dpi: Fix OF node refcount leak for panel_node
      drm/exynos: dpi: Tie panel reference lifetime to device probe

 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-drm-exynos-dpi-lifecycle-821364b5165f

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


