Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852825;
	b=Yv4zG4L967URcwf+33iswLmIZ96kIZoPd3XQ3Veoddyw0vDFcO7/JLDZlnX5BTMezDXy
	 jxx1b8PNL1gwog+d7jhxdYv00ehxoZDv/gZ9BNEDHNS/M4Yujc1koFCwZXas2N+HoFWhy
	 VkdHvIMsvbMDZ6K2FtS+2nOvfW4Gw41wKevUfUNZPC2cgF/qXqhgzU1OTncKnzNNRXjCy
	 6rGgSVBoMWYlYbsqMac+Vo25GL8Tg0IkAWxpZmfjS0UFjQ+yHvJNIoz/pJ1UEGSSjUkit
	 EZtBXTZTlk64tqY1B7/UUaQwnSXey2UjGYSFIS8s8qAclQhUJClPLivg+BnaVbQIz6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
	b=EFgVzmB2fMC9gXehly0pwpRhPMgVCeiUV694L+1qfQbXjSg4f3DogGL1TVKQ+wc9WEUi
	 crZb25Yq7lOu5ufmsVUfnET4C/g2tfbV9fFCalg/rTOzdESej2ubs5ssi9nKjjroeyKtJ
	 HYc/aRPU8Q9L1QN4CZn6aX+b4ewIIgVXCpCAt1l6HA3iZN3UGrqtnE38uVtoo12bRsZA4
	 EhaTbReDje6c0UGpBzUPU90JUnDr4oNlEEc4NMxLuvsDDrS7ALxjKRlmtvCK6MH1tMoSp
	 kJ1HB1M8wHhMTy4JH2VclR7Znvsw4JdhDyk8+bm3+r51/7plGHW2p6beV7kIjES+hcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z6NIH2Zv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146FC606A332
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 11:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146FC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z6NIH2Zv
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4706976a12.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 03:33:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852822; cv=none;
        d=google.com; s=arc-20260327;
        b=HsypSEZH2LjgQKnreTVs6KiyLmyhUhdUjmemfTKfmjl4fOcyw1gEZGv13LpM8y0DYH
         bZm+FxInpbXCu3LWLjzQs24igqZg/s69wosxt5bGr7a23LNgiyOGJ7qZJZXgpxoG4VFH
         fEwXkJlsCmAZo+RhCyx7AbRr6gaE+8bpEO+5gaIr7bHJGrp9rofRnw+P76P0lW2G6VzB
         qnyU0I8oaPX2pt/f6xbCNI3sWCEQMClaqOE74dbJLWMZnmhW0ukuc2IfhDC7zFYtCDDG
         xaJRv/gluKURYA/ZtT1Ywwj7/pvabr8HzsTv7ayMz9Xjtq5igMUdRL9D1swMxbuiJkgp
         lXJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        fh=ofaYNXeDvWxRGq34TnxC/Lm65yQ5oie15axPnF8XwkA=;
        b=HOMIbHzDwohc2fUgdFCUvji2UE1G0Pt6pb9iE4K3Mo53gX/V98wIH6neRdhgj3EjZ2
         Py7p4YTt7WjQuwCYrbEtjYrag143UxO97bo/JGa6sUvDPy4LnK6x8j00BYYzjJ0XM5BM
         Wh/feZtKy2pP5Bf3JuomL12EPw3KGBw6HpkiSCG6s7Auno6OiImZB8MDZz2lmHUnBXKj
         NgUN5AjCbM5WTyoy9H7aKhFMuQgfj+Zib4fPcKocq943OMkHk31rRdqjowhfecJtVOr8
         9dE1tnpZzYlYOIYMmY5RPPFyPz+xATUq3YupgvEChdyiZ2kHhrI2HfMGSj/ld4dROBmG
         Peyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797852822; x=1798457622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=z6NIH2ZvRHHkzGrMzcZuNS9KyuJsLLWj925jRjlGTk/S468nfuJ3KPmXnE8LS26iei
         ddeANNbPA2bKLI2UJTvW9R0D5USaq35vHTeUXYKL1UYkZ7dNSlC5T6MJmtq3Qb8+Da5p
         GfaM2KN7OAFnryLD5dAn8vyHu7Z7lSeOlOWsQKm1YOBp1q1fsLmEEFYGmgOnGl4J9W1G
         1Eth+F0ComqUy2MeZRu9gFtP+V+YAAkESkWPgnAEMCXHgcBKGGZD/sr8plH7NPtFHf8F
         lxiKJXPijERvkwbaBzfp7Gk/Vg/2J2vgQ8zTLLxP4VSIW3lrd28cKLJjR3+DUtOUd9vq
         dLdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852822; x=1798457622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=LUk3cvGiXd5GY9NxzgkA3qv9mXRDofvKrz8b0PUd/XO6QCJ4TTzZCz4HELTpu/ST50
         gbfuLJqkDzmlR39fa8bxcrKeWM3+ZzM0mcsHM3aJtpAU9aHp+/nNuZ6Iz5AdXPelDKn6
         R3ZJEuXA0t0HbdkBCgk/orp0MbMN3miuc/YL0DItBZj8cRpjHxxFGnN7zmeDo2L0ojvT
         qGzgaZdUDwCG47rI3SCAE8GGPfB2ZGdS0g5evP8CYdcPjowx/112vq+wW0AMeFkd7mXw
         sH2UDPO2PEMm6SS8SJYJyef73+LL0ra1cSRPV5k+5byS2gICNPKJfdLyrPlTgfQb6uex
         WFHw==
X-Forwarded-Encrypted: i=1; AL+hErHDUP6I59SvV1x1ZqeQBpbxvqorJBMLcpWpf9R7f0rwLRwZ99uvKMrfxcupnQsdLa/oaBggf3I3EI/i7I6qVyCaRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIVDLV+A1ypmtW51d1FhPvIA9M3FB8L+LpFHAdl+/UnyOPQrza
	5G0gC73eKcz8zNK2fpZD0voF/Uwkj3vFIy8SzVTfESuaah8X2suR5XqdHZcGv0eqIunl6WkfYBE
	SFUdPfff+3tN5G3j3+YrnAuf3oTW8uOfKLFxKFjfGDA==
X-Gm-Gg: AZFdTZfS1o8Jq3rvtmBKJsb7uA3v+LrvLuPhgzyNE637h+dCzW3Q0IQKcXc1j45MBrX
	mlo/RTqSdRizy84/DBLRWo16OXbdERUYDepk1tXeUU1VsaNwOotPHJm9UrJFStu9rzWpL+OSnu0
	KaV4eIeRlejLzFuBPXQm5+6BQpq2wzvEswJ3eB2AKbSDWGld7T/IrLJPXupqI3pos9r1rNbG6Yj
	KJaY4PIy8m35iJOY+IUYYU9yl6lZrg0fPfDOoKBTJpZkozYu4rg6NxXExm1UYj7mS30tOSaT+CG
	pPAlgsagKP5jenRpcz0VtwhuQFe+GEYxP45eJWbVJBZH25xRNsNjqDtb8RpFzH0R/d2YC61zvS0
	kJykuR7idVsyKACu9dEhTEWcWgnL/kJTbv4BpFBjHndG1kDZ7QHehHPXqkCVAFwhgEbsAUStMfY
	5Gd/8MUd6HWfSl2BFE
X-Received: by 2002:a05:6402:a0da:10b0:6c8:7d56:a0d8 with SMTP id
 4fb4d7f45d1cf-6ce646a3f51mr2812064a12.41.1797852822370; Mon, 21 Dec 2026
 03:33:42 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com> <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
 <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
In-Reply-To: <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:33:30 +0000
X-Gm-Features: Aa3M54pjE6YndqfdTnbtvUTKAlSIgtp0xpHkbcnR84MZZ4BcFgTqPK7pfWfImcQ
Message-ID: <CADrjBPo=6GUUQM0VM1qOmWbjfwcMHq1+c=-g42QkFCsYC17=ZA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi folks,

On Sat, 19 Dec 2026 at 14:14, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 19/12/2026 08:17, Tudor Ambarus wrote:
> >
> >
> > On 12/18/26 7:06 PM, Brian Norris wrote:
> >> On Fri, Dec 18, 2026 at 03:46:45PM +0000, Andr=C3=A9 Draszik wrote:
> >>> A dedicated mailing list for Google Tensor SoC development is now
> >>> available at google-soc@lists.linux.dev, archived at
> >>> https://lore.kernel.org/google-soc.
> >>>
> >>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> >>> alongside the existing lists.
> >>>
> >>> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>> ---
> >>>  MAINTAINERS | 1 +
> >>>  1 file changed, 1 insertion(+)
> >>>
> >>> diff --git a/MAINTAINERS b/MAINTAINERS
> >>> index 08f70fe7acaa..409e4e1b0fe7 100644
> >>> --- a/MAINTAINERS
> >>> +++ b/MAINTAINERS
> >>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
> >>>  M: Peter Griffin <peter.griffin@linaro.org>
> >>>  R: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>>  R: Tudor Ambarus <tudor.ambarus@linaro.org>
> >>> +L: google-soc@lists.linux.dev
> >>>  L: linux-arm-kernel@lists.infradead.org (moderated for non-subscribe=
rs)
> >>>  L: linux-samsung-soc@vger.kernel.org
> >>
> >> Since we'll have two soc lists (Samsung and Google), does that mean it
> >> doesn't really matter if Google SoC stuff all goes to both, even thoug=
h
> >> there's a pretty distinct line between "Tensor built on Samsung design=
s"
> >> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> >> etc)?
> >>
> >> As a developer of "Google SoC" stuff, I don't care -- I probably want =
to
> >> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuf=
f
> >> would think differently about the non-Samsung-Tensor work.
> >>
> >> Or maybe I'm thinking too hard. Information overload is the default, a=
nd
> >> everyone always has to apply their own filtering (manual or automated)
> >> regardless.
> >>
> >> If we did care though, I suppose we'd want to split the MAINTAINERS
> >> entries.
> > +1 for the split, otherwise one ml entry is enough. The idea for a
> > dedicated google-soc list was to not pollute the linux-samsung-soc
> > list. Keeping both under the same MAINTAINERS entry defies that.
>
> I think the problem is merging GS101 and LGA SoCs together in one entry
> as well. Or rather having two mailing lists is the result of that merging=
.
>
> Years ago I was using Patchwork to manage Samsung SoC queue, I stopped
> it probably somewhere around 2020 but now I am back to it, epsecially
> after b4 review interface. Since GS101 patches are sharing Samsung code,
> thus are supposed to be taken via Samsung SoC, then I need them to be in
> the patchwork.
>
> If you remove samsung-soc mailing list from GS101 entry, I won't get its
> patches into the queue, except being CC-ed.

I'll send a patch in a moment to split out the entries. I meant to do
this after creating the dedicated google-soc mailing list anyways.

Thanks,

Peter
