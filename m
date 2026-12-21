Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813310;
	b=vjW/rlmdnGOGL5cEERoW/1/w6LsYaPwAfQdE4Q/ruhRtooBLpkgo34X45iAQYvfXlkSj
	 G8wuUJoKBBwI3XVO/DsuX/YxCGPllae7Ehzc4UWH4iNkm7UueDqW7Hf8KrS8CfDhmPUUi
	 OlVTo+hFZT229Loirten9PVaK37K6+Du/NJEocZCAgqWxw+bIU/V0F+8oW7yamIDMDiz+
	 U5KfyhIBWRBMgDyhd86nFokq+b/5bMFdrOEKfSABHoTUGw2pYt7dcD4fnoOxn19YPaM2g
	 uriDiAG4QUYmE//PQE15zAYEAic3rD+4X9TmIQmsGHTbuioDLO6orTZHvXdAD+lZlTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813310;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AHOpU13d/r3pcm2gMmxHNHWHepoT9bAMZkEEFz1COFg=;
	b=Wwpp9Oe3IU6gWj1WSvzfwBpZX5ea2m0fyHCFcZHCl4GdyinX7OATo4vuMO/9krlEk9AC
	 TRlBzgcCKFwj6mb0dFaBBN3mF2ZLAoaE1AsdWQC9QXoh10QdUDuN0q8pO7VFF4TGKzOCP
	 4nAGtizeRLEt7kbotq0iYOb25MzqJANruFfGQDv8paeIF6racKCLEFvZ9vpMowgFNB/Z7
	 aXN/SQ4Kz7FrM44m/qmTGjLjp2p/Z+krfV3CtzjcPoOj0UjpIsrxwBfeJxHbdIjt9fIUS
	 xQ/MMhkZgeMPa7Oi1jyXRu3ibCkOlPt9S7GRtzZOl5U0ZrGEcU+6WEMyyU0dIy2IN2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhAXWTgx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29B9606A685;
	Mon, 21 Dec 2026 00:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhAXWTgx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813309;
	b=L0m+UaNWlGVOkuX4vlwAD5Oh+fIbCjfDlufkbAvTrlDmDTLdhp+5R57OjyUGuAddyRJr
	 XgwEwQrs5jWCCeLa7Gc1tTWNw3TRM9DVWbbFlEL+5rqJWWd5jSICrmy3rSH/+cDShHKog
	 2ybrI8J5xoCahmL2njcyjzRaxHSv1QoITp69yrp+KDpcwvfr/tnRYUB6y8xWwhOfEJRqf
	 l+ZKQ0voDYikfFxbw09RQwEjvCtIlrPjRhm4QA4tmpFqPlUEgGTsPPKga0oWVJ6Sbe0Ng
	 C/2mASHWK4eURPbODYjRKpfsvazp1stOTEAjnRDXXnpLC+RTZfYn8a9mfRSJPQPYo6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813309;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AHOpU13d/r3pcm2gMmxHNHWHepoT9bAMZkEEFz1COFg=;
	b=uJtnIVDKt2DnQVHXdu2tTG45o4gxMSBObtP87dWv653RehJUuHHkZoGH8TBe1fvtN74o
	 gX5wvTpx2BYCJt/ZU9G6R1M80ijkyj3a5tWFXpzPsKsTQDj0TCx7WY2uo0ijJRS9/pT4V
	 IMw1YZxAl3mTE8Dw28FkFQoroxJ/LahOkE4Xf67TvODziiE34KPxaX7p7CjfTL78jdtyH
	 yeGPvCLAkJd77DRFkt85arYbXrfHg5A5gvjiTXvEKaZD5RcYQHvXl0djBNiItjQWaS4w+
	 No0Tybf9idLAGqGkTvsV6xuZ5E9hKaJ5caAthw+2U9hxkpF6vpONQBUFfxC1s7DDUvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 802471F02838;
	Mon, 21 Dec 2026 00:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813309;
	bh=AHOpU13d/r3pcm2gMmxHNHWHepoT9bAMZkEEFz1COFg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JhAXWTgxWT/DUcSuZ02TQirX+3uLjPxq+vH/tBxC+MaQ9ARXhmLwz70lzfsbxD0vB
	 J/41q3jC+MMURTHM7OFnS6X/lcZ4L3vcyHwHAqkz0nMVTyiDazIMl/eKMSUG8HsPcW
	 Nk8nzPBPe++jiJ/FZyw92rerewkQnd4xDzwAVyRIdb5ZwPAREJJfQ/Ci8xvKSFhWnl
	 Dfp7eQA6l4Y82b8R33jjvd3iC6jJnTVLG5rOpVSaq8SQkR9XHhVjZwhVPKO9i3QY/l
	 OFIVWDQpwFEFmIB7SP/rm89XjONh25BYDB3HXSpshYms4w5X9ZnhVoO9os52KcCMo3
	 8P6AnVMS4aTtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3735055E78;
	Mon, 21 Dec 2026 00:35:07 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:08 +0000
Subject: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add FSYS0 USB host and
 HSIC IDs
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
Message-Id: <20261221-clk-exynos7-fsys0-hsic-v3-3-6e9545fa24b4@gmail.com>
References: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
In-Reply-To: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com, robh@kernel.org, s.nawrocki@samsung.com, 
 sboyd@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813305; l=1191;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=QrdX4SRkI1NIl4dFER7O895KRczkK9uH1ShxhUOWhoc=;
 b=OTw209mIlm6GJ0KP7dS99J2PuT6f4ifEWvI+lJnlJsnfl/Ue9YWg32N9NsaHtnHdiJmq/q/Gk
 faUOX2ctAk5BBANf9z/ZZNnugeCcz8RX19kH1dXX6ZBvl/ZTqQAuahu
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append the HSIC PLL, USB host and bridge gates, both PHY user clocks and
the 48 MHz, 480 MHz and reference outputs. Keep the existing USB3 and
MMC clock indices stable.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..1e61088 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -138,6 +138,18 @@
 #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
 #define ACLK_PDMA0			9
 #define ACLK_PDMA1			10
+/* USB 2.0 host and HSIC */
+#define FOUT_HSIC_PLL			11
+#define ACLK_AHB_USBHS			12
+#define ACLK_AHB2AXI_USBHS		13
+#define ACLK_AXIUS_USBHS_FSYS0X		14
+#define ACLK_USBHOST20			15
+#define PHYCLK_USBHOST20_FREECLK_HSIC1_USER	16
+#define PHYCLK_USBHOST20_PHYCLOCK_HSIC1_USER	17
+#define SCLK_USBHOST20_48M		18
+#define SCLK_USBHOST20_HSIC_480M	19
+#define OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY	20
+/* Legacy count retained for source compatibility. */
 #define FSYS0_NR_CLK			11
 
 /* FSYS1 */

-- 
2.56.1


