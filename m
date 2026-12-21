Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813308;
	b=r3UxwQ8wO8JTal3mER2jzS3kl09UsyQcya2SbtHXHHqjZRdBPFeb8cXP+TEIaFqYX5C+
	 6VxOKLSBWiPFia9Fwji8NKjgd9kveTDyccPRVXvqYoO2b+4nkrOGfj19PIngBVVtPmEid
	 78yxS/4TUSi6mTkhzjWnsSVUkQ3tEYQHbD1BvjP93Aj0Xd/tW7YVfIXmuB05NyFjwUlAX
	 Lo0dqQFfKzfnrO/6kUMKflw8GyFzNzGEbCE6iQwybzx8fubJECF3lD46bWU2G29eJbYAm
	 VcOb7EaGj3yC96Ad8H6KZyu/ceCvAZSakFpuNyE/FjMDCBjneaIpMFaPcCfUXSWQXrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813308;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SRpWn70vA2UvZE9EGNkhbeZIGeDrp4eX6XNzDvI0zSo=;
	b=H/V+AWF/s8Qlci/4VAqsMCe5Y3h3lmYbfWQVDiKE8vj+/mM58UQOZiSo3lLoU8uhdgE6
	 IVL2yiBL/IXkMwJpNnWD2hor9idaijBAWy0EhSQWx9p0Aqfw76+MbullB3KLZCbm+XDUn
	 +YMZZnIAAQmlox0whDFwNbQISXw0amhCBfqEN4B9sZsKYVbXewGn8kpcD9+DQrG9DU4oC
	 EV1+c9Tkh/T2eRL6NGnht6WVBRS7sq7fO/nYrJWYMLhb7mr5yhPZlKg3vyHgpPGAY5q/n
	 CIZh6s6E4coP8QZINVQxY+F0xWWa8MFR9pFz9sgO7qNkTVfgluwsTBWBOSs93vVeXQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCJ7GwX2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF10A606A6AE;
	Mon, 21 Dec 2026 00:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCJ7GwX2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813308;
	b=ql1Q8gT2gH7k7cDcZuKbRng5897KsBK8oIENeTbQD75sYBS0GPoOr2kqSuFKEoO7ly1v
	 R9VkSx0A0+ywpFssx6jq71RhCVBqlOLQ6y+pvEjABWablXf9Bc8IaMrAcibSmaH97raNl
	 ePx/4I01Hb4UGUXSHP+qzuTKonEAHvK6SVSLKcufMnwSzqnS9NilMPzNtJ4thIdrlnJGx
	 MNNb2PokEn/TtmcBS1XyX3Vbwj5KQEpPol9hQx02bKjj5kfjhXvu2pRcNlfla7CKlBpsM
	 R03NwuX2RSkL0hac8k1FVWvZF6dHoVXVlw6FSsFANHO9jCIpJ6MqBSF+tc6lpTnqFfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813308;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SRpWn70vA2UvZE9EGNkhbeZIGeDrp4eX6XNzDvI0zSo=;
	b=PDmZnAKirVxAf88VXS8c3YREWD+F/tKoPGOzpdDNQklpwnO6qiXTnQGouCiCLeq7gk1g
	 TtwwMVt43NDhuOz+pMtWOUF1xkm2uHLKA5/eSLyqQLXB9CvQpNjxgf79vcnkwjRftUbH3
	 4S9dSm+p/Imgqyh65FMy2FW2Dy5hBR+5M5+CXrQCNy/dmVDFl2pQ+KCOmP3uq/Lb+FXbB
	 1VPbrBgR9i8hykomzymLV7NkG8q2R49xLFSO5+JL01KWTQnApImsn0WFsdJfR423OVsm6
	 H5QT7/CZy/U7EDev35M1NWChGN0mpptvv1io51UX7675p7IrxDJaEhtZ4dwjJ6jrZrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73ED51F0182D;
	Mon, 21 Dec 2026 00:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813308;
	bh=SRpWn70vA2UvZE9EGNkhbeZIGeDrp4eX6XNzDvI0zSo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WCJ7GwX2TrmEqCWlxGwOK4XRp4VnvA7JTBfWNTYzCWZ4AOdzBqBGmkjtBI7LBF38r
	 FYRpeFYLJC522ifa2Ey+TraboJAS/ol6ow1YnGZQA85l2GccA/M8et4Xwpsy2H0Be8
	 vujchROWgW2XVrGXmojJw8Dbcml4k9FLwgsFa6KCgIgJk5oZbfPsv1kXOe85PsAYnO
	 6f5+q5HXRy3dWR2tlsSIZ0pTgpkLIVK+fiSE9zjrOVtoftO8FYFTiVQo890GKotefr
	 yXF4XFXrU5lvGQuvKEEy83h1mDUKoYmB+QeEpmkwWZriKFcVQPucBfoao1sUMRSDRa
	 ea5b/6FqmnNAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FB5055E61;
	Mon, 21 Dec 2026 00:35:06 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] clk: samsung: exynos7: Add FSYS0 HSIC and USB host
 clocks
Date: Mon, 21 Dec 2026 00:35:05 +0000
Message-Id: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPQW6DMBBFrxJ53anGg8FJVrlH1YWxB3AbIGUAB
 UXcvQ5Jq267/NKf99/clPAQWdRxd1MDz1Fi36WQveyUb1xXM8SQsiKkQhMh+PMn8HXperFQySI
 IjUQP3hN7jQ5tcVDp+DJwFa8b+O39kWUqP9iPd9qzMfDXlBbHR02VThh837ZxPO7QU+ktW1vtn
 UnTeSiCy6xDs0+pYhuCKZmMutObKGM/LNsXs95gv8KXZgFxrUxdDZOU9GNv6Kk+a0AwxHmuLVe
 I+lS3Lp5fk8kGn+m/QErA3BxsgVlmjQ5/geu6fgMVzxsSdQEAAA==
X-Change-ID: 20261220-clk-exynos7-fsys0-hsic-cc2ec10a0769
To: krzk@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com, robh@kernel.org, s.nawrocki@samsung.com, 
 sboyd@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813305; l=1740;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=FRsSKx+xSxhHNEnN4pxD4XA0LsQE6iHWbZXcM0qALwo=;
 b=KjPW/MTmjhVYbXRrzieUC/1dDMj+0RMydHIvEzcLQyFXSfQv9DOZ8eeyFZvaesKTspFT91MkR
 zR0Q6fEaecQA+T8g6s08wmAYDO32uOrXypwwadw/ToYYomcNFnWb9/H
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The Exynos7420 internal modem uses the FSYS0 HSIC PLL and host
clocks. Firmware can leave the PLL unprogrammed. Handle a zero
predivider and lock failure before registering the new clocks.

This is the clock part of the former HSIC series. It can be applied
without the USB2 PHY patches. A board using the modem needs both.

Changes in v3
- Split the clocks from the PHY as requested by Krzysztof Kozlowski.
- Add two fixes for PLL enable failures and zero predividers.
- Save HSIC PLL CON1 and restore it before CON0.
- Link to v2: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com

Changes in v2
- Preserve FSYS0_NR_CLK and size the provider from the last ID.
- Link to v1: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (4):
      clk: samsung: Undo PLL enable on lock timeout
      clk: samsung: Handle unprogrammed PLL35xx predividers
      dt-bindings: clock: exynos7: Add FSYS0 USB host and HSIC IDs
      clk: samsung: exynos7: Add the FSYS0 HSIC and USB host clocks

 drivers/clk/samsung/clk-exynos7.c       | 81 ++++++++++++++++++++++++++++++++-
 drivers/clk/samsung/clk-pll.c           | 34 +++++++++++---
 include/dt-bindings/clock/exynos7-clk.h | 12 +++++
 3 files changed, 119 insertions(+), 8 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-fsys0-hsic-cc2ec10a0769

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


