Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101119;
	b=g3PctTaGhFcjgzcs+M98ui63S7ifThGEOVLGovasmRPb4+5Svy7sql2U84eHWnq+Gzeb
	 tQY2KeHU+Juwtrfdz9Qfbp81gxNwdLiwEA93k21a226h6rQbnGFrK7REvu4nHFTQF9Exk
	 fuZ39V0Jt1eob02lPUFAUAaNDUbbMMdSGGZ2yj9+BU1z28EG8rWRH/C0DnbgatbYA1wCx
	 yd2Q7MkzVsiWdWu91KGprfooFm2cr303fAOIdjDAP6tHL3uVf+3i9zRUyRn6vdqVOjsIe
	 IeSfoS51YJTSt21D2LNfeG95KQCauglwp36/OaRty7R910GqvOBal+bn8hAzXaIIPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101119;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hnbSlH+u4FgxmYF8keXGI5XL2TuQxWWKSsuTp3TNeV0=;
	b=Jjoxhzf0qBQcI0w/j3QF1oNk43/TfYn91UmYeB90d1ZCt+sFLeylJ4GPmPxrbnyIxUl9
	 MVUPPZgU7YIxD5UPeSKrKMgq6WKtTPXRfIfhTqjP/ovzJWbuPcmGA42Cf+L5xhyJZMCzQ
	 0hC2vcf7EEmuTKRiYYx66jYjS5vzdY5/To/KsFju2qY+yo9EeWYP8wYqdvoBnt6KZXRQI
	 IbFu1TJtdp+bqLWrBEHTiLzoV55//jhDlTaF4lQaKWcWzBUwEvLfKzir7+2AfNAwmCt0J
	 SVQ+DunpafiH0AagYA/eDfnBBUEMPQWDUd2tU37/VYqRFIkfpe6Yz6mWRb/269yV0Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBfVSG27;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1B3606A320;
	Tue,  1 Dec 2026 04:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBfVSG27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707031F00897;
	Tue,  1 Dec 2026 04:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101118;
	bh=hnbSlH+u4FgxmYF8keXGI5XL2TuQxWWKSsuTp3TNeV0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dBfVSG27dUhGan3jaoadycDQpFUU5J6UmLefsHdeClNmHbyyWzpTEa0OG0K6cSWkZ
	 MYSIWcSdndoC1GPIcWKh7Q7Mfng/Utyq3bLWH9pAJhD5OHUO0cwrjwI4QdY6G80Xw4
	 PEvl77nV5JKoGrG1chnr+pl9xJb07I/0y5w4TuIKVbAmmwQFp22uWeFRqL2GMjw/C9
	 0yIcJavbcZVi57nF/oX/HgAo4ZveYCC9oRp+I6bSQK8yxeAEWF9xeF/gRvHIDFKQCP
	 OfnW3bugXD2JIv9dHIwqpj0RmAa5M1TEqqZpO5O7NaxEQV5FDFktYO/amnmkVX9I1M
	 zeR/ZbmUv2eoQ==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?D=C3=A1vid_Vir=C3=A1g?= <virag.david003@gmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
 Ajay Kumar <ajaykumar.rs@samsung.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Andrew Bresticker <abrestic@chromium.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Brian Masney <bmasney+clk@redhat.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Danilo Krummrich <dakr@kernel.org>, 
 GyoungBo Min <mingyoungbo@coasia.com>, Hakyeong Kim <hgkim05@coasia.com>, 
 Ivaylo Ivanov <ivo.ivanov.ivanov1@gmail.com>, 
 Jayati Sahu <jayati.sahu@samsung.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jesper Nilsson <jesper.nilsson@axis.com>, 
 Lars Persson <lars.persson@axis.com>, linux-arm-kernel@axis.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Pankaj Dubey <pankaj.dubey@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Raghav Sharma <raghav.s@samsung.com>, 
 Rahul Sharma <rahul.sharma@samsung.com>, 
 Ravi Patel <ravi.patel@samsung.com>, Sachin Kamat <sachin.kamat@linaro.org>, 
 Sam Protsenko <semen.protsenko@linaro.org>, 
 Sathyakam M <sathya@samsung.com>, SeonGu Kang <ksk4725@coasia.com>, 
 Shin Son <shin.son@samsung.com>, Smitha T Murthy <smitha.t@samsung.com>, 
 Stephen Boyd <sboyd@kernel.org>, Sunyeal Hong <sunyeal.hong@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Tarek Dakhran <t.dakhran@samsung.com>, 
 Thomas Abraham <thomas.ab@samsung.com>, Tomasz Figa <t.figa@samsung.com>, 
 Varada Pavani <v.pavani@samsung.com>
In-Reply-To: <20261127180416.3277544-1-lee@kernel.org>
References: <20261127180416.3277544-1-lee@kernel.org>
Subject: Re: [PATCH 00/12] clk: samsung: Fix power-domain, bus clock, and
 missing PLL sentinel bugs
Message-Id: <179610111308.42450.1278226435216362699.b4-ty@b4>
Date: Tue, 01 Dec 2026 05:58:33 +0100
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


On Fri, 27 Nov 2026 18:03:08 +0000, Lee Jones wrote:
> clk: samsung: Fix power-domain, bus clock, and missing PLL sentinel bugs
> 
> The first two issues were reported by Sashiko; the remaining ten
> patches append missing zero sentinels to all remaining Samsung PLL rate
> tables, following Krzysztof Kozlowski's request on the Exynos5420 fix.
> 
> This series is based on krzk/linux next/clk.
> 
> [...]

Applied, thanks!

[01/12] clk: samsung: exynos5-subcmu: Detach power domain on add failure
        https://git.kernel.org/krzk/linux/c/35bcad3721bf4bc8165a1f9346c7f6f28e4ce281
[02/12] clk: samsung: exynos-arm64: Do not store ERR_PTR in data->clk
        https://git.kernel.org/krzk/linux/c/d809eddb87122780b611a05e3223534198cdd96e
[03/12] clk: samsung: artpec8: Terminate PLL rate table with sentinel
        https://git.kernel.org/krzk/linux/c/bfdf1f907b6845893448ca0646b2680d234a68fe
[04/12] clk: samsung: artpec9: Terminate PLL rate tables with sentinels
        https://git.kernel.org/krzk/linux/c/df528ec0a5d5e8bb1c8d5a7e2a5342093223b792
[05/12] clk: samsung: exynos5250: Terminate PLL rate table with sentinel
        https://git.kernel.org/krzk/linux/c/a630e915b1846ddc80938d192750930d351b81b0
[06/12] clk: samsung: exynos5260: Terminate PLL rate tables with sentinels
        https://git.kernel.org/krzk/linux/c/927468d80fde959cf529ff69f1746030eafa1d36
[07/12] clk: samsung: exynos5410: Terminate PLL rate table with sentinel
        https://git.kernel.org/krzk/linux/c/1515365d0a2d44806c93f3256e73bb94aea6d85b
[08/12] clk: samsung: exynos7885: Terminate PLL rate table with sentinel
        https://git.kernel.org/krzk/linux/c/2eeb088d46d2958e88b4ba835e9c9ee5bb3a6b9e
[09/12] clk: samsung: exynos850: Terminate PLL rate table with sentinel
        https://git.kernel.org/krzk/linux/c/32769da72fd47a7a8dfb812c89538bf08b8d0487
[10/12] clk: samsung: exynos8895: Terminate PLL rate tables with sentinels
        https://git.kernel.org/krzk/linux/c/bdf2c06bc5fdd91fbf00b3d4f42ad696fb5d18f8
[11/12] clk: samsung: exynosautov920: Terminate PLL rate table with sentinel
        https://git.kernel.org/krzk/linux/c/540bbcf0ac8f2c3d167da6d455ea53564749768c
[12/12] clk: samsung: fsd: Terminate PLL rate tables with sentinels
        https://git.kernel.org/krzk/linux/c/eda1eb4ef988b0bf701c55a7699e868f60f80502

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

