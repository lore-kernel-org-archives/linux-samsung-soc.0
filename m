Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689550;
	b=z80vo/6eiyTW+L5Fw9nO68sDplgUEKAcOjuaUMTiu4AytehtYrs14tNpCe2Fh4SBA7ez
	 kJ+6WJnuEtoT9gC8aAEMUr4FuKn4nyyLMUWMJ4YTtzEGrJ+x9u35VuzdujhyoQc5L/OEk
	 jUEVg5g9hLFXlXVXL0i4n30x47w8HCNjvMwfzBLTjKxdTFaqtvRo527WL8reGqH7S3gsV
	 a9wMUy9wl24zKaeLYOR3TgdJqid8UXTLSZ2suvVyE30Dy83QC7+CAf+mkH1gvVdMD/bcb
	 Nkyo7osZUN9yMIAvatNnrDVlu5a6eoshTtjzFyVf3ewUlOLMUS0vz6Le6V8d7DMA9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689550;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=;
	b=KdPE5UWpdOJPZlU+08wu6S+Nyhmpoh9dbbTf6Hrc2IrmmVgodtQXHpAOEbr/hgfRdjF4
	 Tt/gOhJoq6a7a2ml8LIBVpz21eTuEWWnETdCKnhsR1gbGMvJOiGhxBjuD3+SZpH09Oa82
	 WaREld1rzGQYvmAV+0pbraH0p1LdLdP3RBYzutpIrXbl6uEAYpp0ydOb2HczCm/nQMJjk
	 GDksl+zV4hWA0cqyYvEDvg+SkvJIhf33l03iEyktJgffOkGbbsiCE04vpYAGka0mqaOSF
	 iE/tJBln8T8TCywgN3HkCddDqAeU+jsZq22ggRSrhSprjD1s1i+fmoT+TR0fmDcNynA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLAA+rF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF84606A32F
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLAA+rF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8401F00A12
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 00:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689550;
	bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dLAA+rF6TwCKNi/hSdlLqJD0wmU/WOQCQXFH+momD17EfZg6w1Kmm/dZDNpYwq1/L
	 ZtFXx77McfjRq7a1LmBlk+6ZIvK3uHUylkM87ywmo8jofKecDQ3F55L0KzWMM/lAUM
	 cH0Ja/ccNOV5WY3ruznKc0V1dLW1KkoB1DAbwou37d2VEqXMp8D4aUqmFNKSbvmiWv
	 C/KURTkClhbvm4VEDHNEX585s9eeWQKvuOegi5QMcXVpHOk8272+kYhsuNs/MM8Vd2
	 kuZxDZJ99hkAggW4JpiCB39C1tVfZg2xd6bd9sVV0tfItOme+AidT9MDVDZTpXYSRn
	 8jt0uJarkrPsA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so924421e87.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 16:25:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGHdOJhV5VrhHLpUwOukUm2jZBwPDMDf2qmH30KuNb/AtQxHZJ9hiV/+zlQupYGfwak1u8TiElcz1qXqgdQn7B3iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6PS33UXOY2HiahxbruKx5QkqeCtZjJP1qehchKx3RfcurYn9j
	36xTwUcaVAu5v9rtk7tLLuAmb+/Ee6kQTlosasEM/qGjZcqX3OhLHKfFGzwAxSV0NNf2hm6SS3k
	ZlXFi6hyDRI21Agso2kJ/udtcyC1j8bM=
X-Received: by 2002:a05:6512:3a81:b0:5c3:9ca4:bf60 with SMTP id
 2adb3069b0e04-5c39ca4c13amr1480504e87.15.1796689548765; Mon, 07 Dec 2026
 16:25:48 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207051459.576858-2-krzk@kernel.org>
In-Reply-To: <20261207051459.576858-2-krzk@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
X-Gm-Features: Aa3M54qhjQKbRn-EC_CZOsVRUx6Sb_8CebcG5pZ6slE7OBJq4MNy13nRTghhrno
Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
Subject: Re: [GIT PULL] pinctrl: samsung: drivers for v7.5
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sylwester Nawrocki <snawrocki@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:15=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:

> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/samsung.git tag=
s/samsung-pinctrl-7.5
>
> for you to fetch changes up to d795f062a8d693600b8bda45ad820ac39ef2b9e9:
>
>   pinctrl: samsung: keep bus clock enabled (2026-12-01 06:00:04 +0100)

Pulled in, thanks Krzysztof!

Yours,
Linus Walleij
