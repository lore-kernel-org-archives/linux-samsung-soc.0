Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947968;
	b=IChtVyTXuYJxBTs0H26VMFbtyLnNoe6qyBwZdJKmpour8fdM1MhZHnWZBh722VL2SN3g
	 FQsneSoDsBhmZZvtixNSfPw4bniBpXx6T7hmkVsC5q5/TRoYqFth6RjrXNyEhRDdJ/Xvy
	 paAsL2qcnJ9B5rFbPT2BsjHw3nm9I0G3P+cUBvmz7AWNbifrTPkE3UsqEsaWoNAO8Pn/Q
	 OtikN71LXB2cd39JjZSyW6IriP4YXBMnC6D8+RCa4OIIUQNAuCndrYKboUuL/7wOCC9pb
	 u3SQToXJbCWcAKQM2kIWH4a4agQ5jDr6Sw1YssjPtJMFFkcgRV+0qUih6rNjPlwSI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947968;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kApF1DAMfABV+HzfnqWDyaycmEoNscqrO+I7A1hsOVc=;
	b=sGAkYAhSWu7wMSkOc92VDUhpxOXg+oxwGfpdqJAlVtf+5yTI/ZAI7bIiax+g1oYKoUe8
	 FvNDqWp3npOautTo4OYfTxuqsKjftlu4anmkseVA008Ln/U4674raHK30Rgm5DX5pXegP
	 5Yll6tIKy5oWTHmL5tom6frK6siUJ8KEBZCLB71q/2PPOIOwv6RbNbKaPcG7TcwVNZqTw
	 uD6T5eB70VHA9apRVKmEbWjUWk6pdH37Tcvn1yRlceH6u61H3DzqkRBtQ/pw08L3msmlY
	 CnDLWvavtiPszyQf5gyCK9psCRyDxXLq+bDnUI5AHHFKOTz2Lz2Jui/huinXS9ZO3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bv29JUP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEA8606A323;
	Sun, 29 Nov 2026 10:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bv29JUP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896DF1F000C1;
	Sun, 29 Nov 2026 10:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947968;
	bh=kApF1DAMfABV+HzfnqWDyaycmEoNscqrO+I7A1hsOVc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Bv29JUP8Lhd6mhnR0739Rb/kb5NDfChAFvHkkzO0PVq7fLXclrGti2pcQoGqRQfTR
	 MT7ZBDn1axbwLilXSRwturvVVLW/5jn3bCdME2mKFEI3tKEpbUhQ9qf3COo5SkLe8D
	 oU5htR+c96s0Q15lThcW4jthtqzVxV6GMfXWfHyyP4dWVEh00Id8+0UQmjiEHQZRXd
	 hbmvL56RDBnwYdKsoD/LF/nb1H84rQp8GEDijDpwhDCHOxkOCDXoQ4MayURDCHAdhK
	 z7r/zX+EaoDFeEgheLtTjFJnzT9wWp/0hauPf8ojvCoLc74HaykAuL6izZuWVtXn29
	 m3QqObPKOKClw==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: krzk+dt@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com, 
 robh@kernel.org, conor+dt@kernel.org, Henri Ommer <henri@ommer.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261121090146.39170-1-henri@ommer.net>
References: <20261121090146.39170-1-henri@ommer.net>
Subject: Re: [PATCH v2 0/2] Add Samsung Galaxy A20e support
Message-Id: <179594796210.59682.13089814025766359676.b4-ty@b4>
Date: Sun, 29 Nov 2026 11:26:02 +0100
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
X-Mailer: b4 0.17-dev


On Sat, 21 Nov 2026 10:01:44 +0100, Henri Ommer wrote:
> Add Samsung Galaxy A20e support
> 
> Hi everyone,
> 
> This patch series adds a device tree and a dt-binding for the Samsung Galaxy A20e.
> 
> I verified the device boots into a LightDM login.
> The device tree was tested with the device tree style checker script, which resulted in no warnings.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: samsung: samsung-boards: Add Samsung a20e
      https://git.kernel.org/krzk/linux/c/d729084edffe8eaa4cbcb23f3e48ee1695f718c0
[2/2] arm64: exynos: Add support for Samsung Galaxy A20e
      https://git.kernel.org/krzk/linux/c/9b6dfa36747ac14baf14136b2832084e6fbcc09f

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

