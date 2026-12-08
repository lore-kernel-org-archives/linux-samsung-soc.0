Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739216;
	b=AWTIYVaDygKNrC4vkCAIFWQAPTmAxMbp3kJDqeu4LP+Er9v8fvBx37PLqdkpybdUiTJW
	 oTGlb717L2JBHOEPRHfh3KPS+Zk0ynBA8Ij3sSZGrXIqeAGOy0xac7YU/6Gx+njtpFdGs
	 aplci99JqLSh2hJoHVQ+1ZEpUQWn7BGUGah3YtWAd21SAl3y9lB23qnFcKMCLpUxumi4C
	 XIZMeg/7s0TLVUBCJ0Ii4dFYYGeIU3J/KzE+KW2t70ffEpIlJNNIoOvbqngujk6Hs0+UL
	 zrQAgnap4chdww057Xk8ef8dgKjAftfLlS9nNwp0jWK3GpPaYSnKdG+Bp9Ac6g/NgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
	b=ONgsbApq2lglbD580YrFpwhDiZSreeBJ60HlLaKtmb7R2/2NnnnvuSM6OvUbXmHFkOsA
	 YJ9y+Ny4115j60qIfAtFEYi+of2/BjpzzVv71qYArjtHZ8nx7pi6bx5GWI7P5v7VuyVZ5
	 bDrQqn/ClVCELiOIaybFcpA2l9MdQ1vArb6P1fPr4YAHyHDnCaZIVgXEgyYXeq2wSomKd
	 MRBTYPkpBueuRlMOsvNnuAmFN7hXR0KPw3u7peKt8scpzVzHZWVQ6JFsXeWfdMee6KnRW
	 nDdjd2qkVWEMQeflFEOAtGorPY8IfnDCvOgNsVh5t0LSprnOmfii9h+7eiyKmbl6Hag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7540606A6B5
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 14:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7540606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e3b22e971so2196188f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 06:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739214; x=1797344014; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=vqRE5URdc1x+RaJjkfhcmZHnx1VVRqmmq23HTU54zt1fwde4HnaEQOo8bDA96ZvFSh
         nR2rmLQrHirbNIvPqNuk7q4mZo0z+pV4nMG9Jp5efFQU9EAXiJQU7cKvrPxxU7oQD518
         abVCVZCJygUjC1RR/zmQDlyo4GyfrL2W0Qmss+TlfeRUaAsqYY9TojXrP/S423TXtKyD
         cFL/1bZCbcvHj4eVxKXdvVIkLwDDVPUq5v52VV52De+XqzhSyDkhKXn4CTfpcnNA8eRt
         L2xZHyTNHpWU3nVHaOqgIiH0pDug8vzQvqxZLEziJtd8Te/FiZFdhWHCD75OLn3uqAnv
         demQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739214; x=1797344014;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=hvkLE49rE8qiFh7CnCh0bv6s3dicIhFR/eO6a3gS+UqhWw+moTkpmY3mjGRWogq3kf
         +Ac0MP+WsPzzmlbp7EFFygNsPJndcRORQ6tWdrk+A4dSVy+gv0YpQlFmKbjy7b4mbjNH
         mIVeCXQhFmF16PFGTK/WOLEu3jgmUPWLLKzV4H5FhDn1S0MDVAXWQ8+rMQm7HjHs2rIK
         ou0Scv3GyMYeckaLFY0X/kl5MovylM6LvihduhRpbkZoJaY6mPZgQefktNIWraLRsMdd
         oT7W2Mb0ds3BeyUq92crnV4BfFlujk6ztK0o40V4KhHv/ZWAofqN6kJxpmFcbleU9fmm
         X/ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEbUUW637H6nY62Je9IT3DD7hsKZSKhbK2kP9dI/jy09rRl1/I4vf9XnD5Y5bxV9ViG7lXpj/+u+gjHka+vyeLfjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHuzDQmt2BL55iSkmQd7xA3a5kupkK3Wt367wEdDjH2JaMaSef
	fIQUVPLdRQs1O94mJOw8lkE/o1qPp2szKy8QSJ/eqKpRZTtLsPgBXVIxsIwDMLkTD3Q=
X-Gm-Gg: AZFdTZeRzoshJRJa3Ysg51bHcWEuGuG11R8Ooc5P/c1Y90lcAoRSR42IrJSzbHJ8kyR
	ndZmALN7zaqvL969V4YdSUZA/GKv0dctnt0XueyrlsqnLVqV8n17CksoJ1lGV5k9hX6XPgF2xvK
	lz4WX7xzodkld+Q3jZy4nfac9VAKbJZrtvQyd2O16bXMjTBIocjuFalUBWPJRfSxWzXOiMJhXaV
	Rnoo9hmXi12kjv1qWmPsC4xq4V5mkUooLdFEAUHx/zrujecLtA68HrSKRCxDfbRMjJ+pIbi7dfr
	P5S2Cj2LGba1ajjKAQ5gwBltiWxWkc8OQ0t59dfPPnM6CDzPJHwcOpR26lJYsC57aokcbbwXWzv
	yRSQ5Hkts6f8z62iLxoefD9cvkdp2fMtEY+ybg2Pl5LrgeFmMpJEb2kUu+5PfP1am+VW3CGzOCR
	olryiAOaRFmtHm8tfuxTxCTohPWrVb8O8Kuo9k15iSGfFfgZBgm77lZmrNE70zWAH0SB4fwpUKV
	cGubpOIlRDHPiCMDlkMTHFGHjguqA3CaGQhVdH/bjz2fanJPwPEDBnTFq6QKMVn6nCYtzt40k5h
	rOzetAJRQZYEQyRfSU8cRvOQftgTjtpyamcqPLdbBL1BIoKyhgtukARiCgpzFbi5izxOwGrMMj8
	JYkRpoVQe+U3Vx9G5AsmFsKJpH4q+Q5kmkGYMeOE20tLWWNb0Hw8wEGmQd6phHCCUXtJOZ1zslw
	090HD2
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr27455250f8f.9.1796739213871;
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm29803174f8f.46.2026.12.08.06.13.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:13:32 +0000
Message-Id: <DNFEW78WAR8L.18QG6EZI441T@linaro.org>
Cc: "Peter Griffin" <peter.griffin@linaro.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Alim Akhtar" <alim.akhtar@samsung.com>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring" <robh@kernel.org>, "Sam
 Protsenko" <semen.protsenko@linaro.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen
 Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] Initial Exynos850 ACPM support for exynos-acpm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>
In-Reply-To: <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>

On Sat Oct 3, 2026 at 3:08 PM BST, Krzysztof Kozlowski wrote:
> On 29/09/2026 04:11, Alexey Klimov wrote:
>> This series adds support for the Exynos850 SoC to the Samsung ACPM
>> firmware IPC driver.
>>=20
>> The Exynos850 contains an APM co-processor that handles IPC messages for
>> clocks, power, thermal management, and PMIC control. While it uses the
>> same underlying ACPM communication machinery and protocols set as
>> the GS101, the exact implementation details vary between the two SoCs.
>>=20
>> Those protocol-specific differences will be managed individually by the
>> corresponding protocol drivers. However, a dedicated compatible string
>> is still required for the core IPC driver because the Exynos850 firmware
>> utilizes a different initialisation data base offset.
>>=20
>> First patch updates the google,gs101-acpm-ipc dt-bindings to include the
>> new "samsung,exynos850-acpm-ipc" compatible string and adds clocks
>> descriptions for clocks that can be controlled via ACPM or by Linux
>> directly.
>>=20
>> Second patch adds the corresponding match data, base offset, and clock
>> device name to the exynos-acpm firmware driver.
>>=20
>> There is a dependency for driver changes on clk-acpm exynos850 series
>> which seems to be accepted/merged:
>> https://lore.kernel.org/linux-samsung-soc/20260915-exynos850-acpm-clk-v2=
-0-ffad4a6b3fb1@linaro.org/
>
>
> I don't understand this dependency. Why does a firmware driver depend on
> clock one?

Sorry for the delay. You're right, it looks like there is no
dependency.
Originally, I thought that=20
acpm_clk_pdev =3D	platform_device_register_data(dev, match_data->acpm_clk_d=
ev_name
						PLATFORM_DEVID_NONE, NULL, 0);
and adding description of clocks in dt bindings constitutes a dependency.

> You do understand that mentioning fake dependencies only stalls the
> patchset? I would have applied it now, but because of this question, it
> will wait and due to conferences might miss this merge window.

Yep. Well, we have now more understanding what is going on with ACPM
clocks, which ideally need to be fixed to know what should be in dt
bindings.

Thanks,
Alexey
