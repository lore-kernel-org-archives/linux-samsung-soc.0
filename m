Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757536;
	b=xSeVqIBGlXgGU9VCtWo/A3Q1DBmm9QjVL6XzNTl4UESE3CRZ9HntXGIyBOg17qn/OdWj
	 uOW9lAev92JHXl45CLQ74xsMTp02DPBCdEt/0fFGT3MMqMoVx+8Bq0pTNQPDrC8Utc7W1
	 1I4taibp1PzRx5o+9QsdjR3psuxjrAfzq+YzlxRLY27zjupLOAtIjjAeglFGYKfeZ7Bf6
	 xmvpLzN8n8hMGKcdzOpF87WF6SMt2rtUENTMcuS3RlF+zFM+KDIvaY2xrkTBpdd9vuQwN
	 J7YU9PZfDVLUc0TlWcCxcezucmswNapaqpumi39xCWv+zrhApaGpavzJsq0C9/oZhzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757536;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=k66NoHhgb1YcDUPwnmf8/plfR6XWmJ8VSFAj/uxJm2Y=;
	b=bvA1m3zz426AZKNX3yGDyFCJWixsK4LcIdCtjNoiLP2rhaqZcru6a2ZfGje94jQrRlov
	 X9t6+uKHkwJpN1JokSbf7sV3/rOEabrXJ/oazUEqxZkT0MIp81h1UCBUuDm6xrUuOHWlA
	 K43F2LGCQSRuxEqpM0zK2Kfxjy0HrNQGQTrHVimps07Ccu9AbtbRyEece3JmqquHJYqK8
	 Y7TQcgiqHjW4N9GI/LAvVQiDvLSEqP04XTokRcZu2+dYB6LvaAFDzD8Kh9N7xjF2nK8ZN
	 e15Bi2kbtYRGolkvCDnEAH5+OFj7QPUfd+zKqc7cc8+Ey793nZi0VxD5H7i1ptu38lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsMBkPlU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBC6606A31A;
	Sun, 20 Dec 2026 09:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsMBkPlU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757535;
	b=UPO+AoQNprqDvALSuRowvlGv04FAZkLo1iqpzW8x0RlRH2cGucndc6DhUHlheYR05PVz
	 Qw1gHV1JjxT2uxSH3tMSyBo59RcG+ne1hMFo6XlBQG/stfvOfx1jw+Ykhca5AUokDqPSN
	 AwPoYBYjl0I1vxrlwZjTHiAuCLBDTYgA/tH6ZDhr0+TpUlbJY6lmsCL8O09F0rqnCgpBS
	 8AflLNYd5bIMgYzMAyFpLJdc/USl/8l/JfDCGkmo5+SFj/sugAVZQ+FV4M/xRKwbqPVtY
	 ypZdN+x5D4o7YncyLpvLHJ/4SlAusFyOmJvNkP2x7SawmjPDRpmCJKQoauiTOzE9S9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757535;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=k66NoHhgb1YcDUPwnmf8/plfR6XWmJ8VSFAj/uxJm2Y=;
	b=Mx7vk+LCkOXZ2fzhrYUQknwUvtCPtoS0e+Eht4zTNrq+6UjpwuO7TRDzB46aY2cSrpUS
	 s+IXwooaG4BqA5Vtlsyq9PHd2wINnf5eKgL5Ttgk2R7edGZnqJAK660gBnhYQ2dUgo7P4
	 PJwVCp1JYaOmCga0vtADRkUyEYX0TFwsZU8st0cnQQwlww3DO3tMKBuhEFmZsAuF/Kw3C
	 NwsKPUQ4Hj1Bw5gyRCP+mGN+YVSf6LOJuaBQRDxMJscolWlGCRTKg0p8n1w8gUnGU5KKg
	 muTt5O2TvsYCB0/c5KPFWkmnBKRX3kjwkJtQfTOEtk7IpMcHaYCZ4Zr1eR3GdpzGdEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DBD91F000D9;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757535;
	bh=k66NoHhgb1YcDUPwnmf8/plfR6XWmJ8VSFAj/uxJm2Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UsMBkPlUZfvyWYMYVD+7Rmx5CVbE16m9BewhGz1hLciornIfAHeTK/lJLXfJU/tUQ
	 HoBlMqaFz+6A8NyzeEp2WhzTSFeJBiIvHWF2/xV07R/0sLOfN3CLpYxN8Q4gk3Czdc
	 7gOdXBPy/1PWMCC1xnCA3ujf04k/WC5V5LCg98FzIQZ8NpzirzGEjjdt5iwJKXsILh
	 L51484iAt9H1ERSUiokSlYjcp7nAy2ceOKOMra/skecFtY9m925leMvRpbyQzOiOUd
	 zHg9vJPAupKxLb4wCo2ns+dfyidx8O8oXYIjtFz9TeBKXSI2ZSDEafl5A3hv/aOWdh
	 93Rwp+MgY0lUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDDFC55BE5;
	Sun, 20 Dec 2026 09:05:34 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/4] phy: samsung-usb2: Add Exynos7420 HSIC PHY and FSYS0
 clocks
Date: Sun, 20 Dec 2026 09:05:33 +0000
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2O2wqDMBBEf0Xy3EBcoxF/pfiQy0ZTUNusKYr47
 01rHw8znJmDEcaAxLriYBHfgcIyZyhvBbOjngfkwWVmIKApAQR/jjsnPVGaB57IAMdtnxdSMmc
 jBcsNNFZUlccaNMuaZ0Qftt/Evb+YknmgXb/efyPiK+Xt9aoxowm5XaYprF0hLBirUCnfaplP1
 K5xulJayDaTR+WcNAiS9ef5AUFy3YrQAAAA
X-Change-ID: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a
To: robh@kernel.org, jbrunet+clk@baylibre.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, sboyd@kernel.org, s.nawrocki@samsung.com, 
 cw00.choi@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 peter.griffin@linaro.org
Cc: neil.armstrong@linaro.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, mani@kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=1789;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=80c78w4gOhtrMRGc4yp+93g/Y5Cq8wvHSsEeRB56ynY=;
 b=R1W8MlVujbR8wULokaI4eaKGp9mYI+hipz7hIAInb6h+t1QKNA4MXfAzxL/OxByKWzRoTViGl
 jeHytCoCDYADikTFlteeTJtosy631npTmdV46pAyMYg0P/7e1vwmfK0
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The Galaxy S6 internal modem uses the Exynos7420 HSIC link. Patches
1 and 2 describe and implement its FSYS0 clocks. Patches 3 and 4 add
the nine-clock PHY binding and driver using the common clock framework.
These pairs can build independently. Both are needed to use the PHY
on a board. The PHY shares a PMU register with USB3.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (4):
      dt-bindings: clock: exynos7: Add FSYS0 USB host and HSIC IDs
      clk: samsung: exynos7: Add the FSYS0 HSIC and USB host clocks
      dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC
      phy: samsung-usb2: Add Exynos7420 HSIC support

 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  |  52 ++++++++-
 drivers/clk/samsung/clk-exynos7.c                  |  77 ++++++++++++-
 drivers/clk/samsung/clk-pll.c                      |   4 +
 drivers/phy/samsung/Kconfig                        |   2 +-
 drivers/phy/samsung/phy-exynos5250-usb2.c          | 123 +++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c             |  72 +++++++++++-
 drivers/phy/samsung/phy-samsung-usb2.h             |  14 ++-
 include/dt-bindings/clock/exynos7-clk.h            |  13 ++-
 8 files changed, 344 insertions(+), 13 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


