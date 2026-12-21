Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859665;
	b=fwC+7NMs3rGwnpByFR6GV9fQM13Zz7BakAecVWuB88X0cxFnFo19gXzXcPRsZIHqO7BB
	 zVWYe3udI1Nr5Ls5XoFB1kd97B6t/peY0MKgCZa900xpLXZbbLRW6nY9+W38ajdnnl9U8
	 OwJpzpJbaNRM/5X9BHKtEIcK9yEbL0HRLnZ9UronSaJc/CV2tT0rp7VThL5hTOLc3hWUa
	 UpigDWaAtPWZRkNxSIOMFz3teoh/QsqDZtsmbaZe3RIKZ2V6NvEIHzXs1FzY65zzhgH85
	 i5+ybvC1E3cbBGHLwBHERxo+bhi0lYbBk6FFmnVPsrkljI+j1xsz27Af5MoxjoNiNIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859665;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QULm08h2CL+fc0M0dpEknt2RFa9g1G6IeHsRyvIv1zA=;
	b=VLqxjUWX6X0B2LjJ/aQICQJM18RAlzmJzh7axCofu2LBpbMLmiWKmJLEh+oulEPTe3hG
	 sJCatT+FEjTwEF6Neg06SPojBQ75tm1FJEKdrsQBwmsZomE1ElofgUlUyco3Ncue8SGyn
	 vX9V68o0XZlkobQvPqRq2C8ZKzGBMaIgwtb73UJC5q/id0+G16ycAPHkTsMlZaCpJML6K
	 rOpcwAe8UGdSjR/a6WYfuE+DJDJvyDCLRO4XiXf+sNBuJLkOCOihy3omTo3wW+W4fhzTf
	 DiFVoJgtmWlsuQDJPWgNVNzalvUSzS3CO9Kzv52D+DzIJ9IsqoFbsmTF0fmYhkNDrXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsVLdjq1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9550D606A69C;
	Mon, 21 Dec 2026 13:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsVLdjq1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859665;
	b=r2zrL5YbROfKWx9JpQzkdgDmrt7OtPnQn8B56XCk2LYHZRkHXJ9eBZ1mW/NJjWdULGei
	 O9vAO62Qi+NamchbcQl2/e4/AylRlv1P5c5EaLqOMd/zLYRPdeXFD3FmNFInOGMSR1dZW
	 UZDpf/OACPOx4YQzqzyKeutFaS4FizW1leJuccdfNps2p+F1YL7hPEFRPy7YkI9G44Sv9
	 RCalSgy5Z6rgN0My5dkg2dr3VuBt398oKOQNBb+QenRiBWS8Y1p44T2OOBJb/Mjia1EKt
	 Br1tH3P+XZVGh2DQSxTMTh2aWmbTb9YIhrJER8owc1XOhG4ifS4qM+GV1EOGzlFuFgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859665;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QULm08h2CL+fc0M0dpEknt2RFa9g1G6IeHsRyvIv1zA=;
	b=wlGmbHq9WEUtstIvmKxT1GoFgidcAQr4ZJTgqK2Nz/Qev58N8tiJnYS2FiaoPmVG/9EJ
	 5U+KUT8k7Tfu/g2gS4cN71LrwJzmzmoeDf5vvBUkNpuQUQNHTxBVOrQz6grGQ0b+wffN2
	 r2vtYBRpN6s2/bDj9c1jq15VasXUt5nrPIaic+sGvPqwZDvgA79wWzyj+tUHgbK+hFbHc
	 DuiEIcDLMO3URPDGZBqVSk+T8m3vt1wbTL/rZOPcFvL3Vf2lZfHvLPdK/gNX5LvrgsjXL
	 w2iYqor8J4eHA4r4I1PXcRUNRLkOJWe7f0FfRyPiFyOx4wMJm+DkFGv33u8U/37d8XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58B731F000DB;
	Mon, 21 Dec 2026 13:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859665;
	bh=QULm08h2CL+fc0M0dpEknt2RFa9g1G6IeHsRyvIv1zA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gsVLdjq1FVGiEyuM8w3mg6jg5d41UvXYufIdQzmHnmaYVVcgFCngtaugcx0dLUWtB
	 P4/2Fce92Rk6KgZcajrdJm3u/uojERmlhldWmYCe6yj84Z9lBYOX2+3SFNgw2H/gUQ
	 C7V2CWujTL80Xx5LK3aF3cYFaSqriK7QtGq+5eDytGCY7G2kBylxYOPY1V9T7JmHSQ
	 h2ruWkmcw3o9Prz3NVC0fv4+6D5CrB04OvJkiPfvvCJuEFp4/gOEnqZeqTeXDNrpJy
	 /7w5j9wjaimCGTgFzrdZP92aOXyrabLLToDLfO4VoZNQalhX2HiFD5bsznrmXu+Gzs
	 o+5RvJ5+dnmpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB02F5628D;
	Mon, 21 Dec 2026 13:27:42 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v4 0/5] phy: samsung-usb2: Add Exynos7420 HSIC support
Date: Mon, 21 Dec 2026 13:27:41 +0000
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XQwW6DMAwG4Fepcl6mxAmE9bT3mHZwEgOZBrQYU
 FHFuy+lO1Q7dcdfsT7/8VUwjYlYHA9XMdKSOA19DvblIEKLfUMyxZwFKCg1gJKndpWMHc99I2f
 2IOmy9gM7m99aTkF6KIMypqYCUGTmNFKdLvuKj8975tl/UZhu7u/ESOc5757uY8IjkwxD16Xpe
 FABfHDkXF2hzSWKWEY0DpWtcqrJxWg9gRU3vU08DeO6/2fRO/Z89UVLJS1QUWhHtVL6vekwfb/
 mJju+wH9ByGBh31yZL+Ksjn9B8wjqJ0CTQdImGlchOo+P4LZtP0gUgobQAQAA
X-Change-ID: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a
To: robh@kernel.org, s.nawrocki@samsung.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-kernel@vger.kernel.org, alim.akhtar@samsung.com, 
 m.szyprowski@samsung.com, mani@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859661; l=3277;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=85uSF7DwoJjH+/iX44PuS5DzYDbMtdlsBNVZFL7jTAI=;
 b=sEdcZOWMY1IS6NR0otrEulsJIc7nsVSZxZ5XFKNToGxDhR/vF8gDUz6TnF/HfIAr/7M7S25XD
 brOYUhhdnEgDVmY82tqgRxYjsD+p80g1AutY98VYEwTYuJ0imZ6JMEY
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Describe the nine PHY inputs and add the power sequence for the
internal modem link. This series builds without the FSYS0 clock
changes. A board using the modem also needs the separate Exynos7
FSYS0 clock series to provide the inputs.

Samsung's EHCI, OHCI and USB2 PHY nodes all list the bus and bridge
clocks [1]. The PHY programs the EHCI interface as part of power-up.
Keeping a PHY reference to those shared clocks lets it run that
sequence independently of the host driver's probe and suspend order.

The Exynos7420 CAL code releases host reset before setting up HSIC
and does not issue the separate PHY reset pulse used on Exynos5250
[2]. The last patch follows the Exynos7420 sequence.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L1127-L1155
[2] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/usb/phy/phy-samsung-usb2-cal.c#L28-L66

Changes in v4
- Split locking, clock handling and VBUS handling from the new SoC.
- Drop the frequency from the reference clock description.
- Link the downstream clock lists and reset implementation. Keep
  clock ownership and the Exynos7420 reset sequence unchanged.
- Link to v3: https://lore.kernel.org/r/20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com

Changes in v3
- Split the PHY from the clocks as requested by Krzysztof Kozlowski.
- Restore host then HSIC and wait 50 us after a failed isolation.
- Exclude VBUS from the internal HSIC link. Keep the clock assignment
  and normal reset sequence unchanged.
- Link to v2: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com

Changes in v2
- Rename the two 60 MHz inputs to free and hsic_phy.
- Select a separate Exynos7420 object and explain the reset sequence
  and shared clock requirements.
- Link to v1: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (5):
      dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC
      phy: samsung-usb2: Serialize power callbacks with a mutex
      phy: samsung-usb2: Support additional clocks and rate checks
      phy: samsung-usb2: Allow internal links without VBUS
      phy: samsung-usb2: Add Exynos7420 HSIC support

 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  |  53 ++++++-
 drivers/phy/samsung/Kconfig                        |   5 +
 drivers/phy/samsung/Makefile                       |   1 +
 drivers/phy/samsung/phy-exynos7420-usb2.c          | 158 +++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c             |  85 +++++++++--
 drivers/phy/samsung/phy-samsung-usb2.h             |  15 +-
 6 files changed, 301 insertions(+), 16 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


