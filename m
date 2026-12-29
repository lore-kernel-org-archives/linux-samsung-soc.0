Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534564;
	b=1kpwtBjR9/NakbsU7fkVxrM6rpYQA8SS9jOvwnahT2ytAYckpEGEUWRvBV6F/hLogUjn
	 yGQ7XC8ShBDaVGVZGAdcwns2HoVfR/zt3poaLlgfcJmBgiEEH5XYOUBQv3QBs7zA6VtQe
	 xcdugC0Cqj/CZJvXzB/6bl/Ni50w3O4Z6fbDQXa/MJ2Qdex56Y0stCcCfAdtnRAiePOtL
	 f8vEd5wrf7aY3Bj8ufY85PlhcB9+P+maJ8SXTsTvEZvF9KP62crlZApqCh/bsLdC3dIay
	 xonTiyRYSBsRgmAsoxbwxSgmFCOdLbCyp815UMo/cnqylOtx0/GYGLT4aaKOysU39Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534564;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yAYS7M/hudZ4IeByLA1wK9X6/f4dWJUtRYNMk0a2DMw=;
	b=FmHvnivzeEnLX8vgQsybz/k/1QhvxKsMf92ZqnMcMf2OHe8BoPR1r2V11UvQpQVvYybc
	 Pj+3wNJjXp8uqLVNiEQ+WTl6E4VTJ34gurdL3hrQvhESmsNXzJfIUIJrerUl9U4lqXGWq
	 EYswOZnvtiISzNR88+1KPL3Wl8o4Dy4Keld1dlml6+iOE7CkhMAwp6ay+XRmuBZVDyneP
	 OIDWwU482yHMBkVWLxGuKsv/eXnvA0ULCVxNcPEoNofAPwygWww3uMxvdvNPARS013Cfv
	 090yZaGxH9zkX0x19unEXa/4d6p+i51wOrj3Txk44aQXxnutsf8+8eXvli8Xznz0FDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gxQB5O+J;
	arc=none smtp.remote-ip=95.215.58.159
Received: from out-159.mta1.migadu.com (out-159.mta1.migadu.com [95.215.58.159])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7CB606A335
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 08:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7CB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gxQB5O+J
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tahOyoeLOLH0pYuWedwVh+Ogm5ZhrCcr6Jth7uwTnPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798534562; v=1; x=1799139362;
 b=gxQB5O+JmE9DZrKqwJBsIsJrZ+Pv/WskhaKOuZy/v9RDXErBX7df8jRRAKdxo0OkbLZvhXb3
 eVcMTCGVFMqlAB9FoOT8RJm0neyPsJ6beNmTP+oIH1yXsycpxXzGtczlbXpK55h4XgsVTOLoyMc
 hwI1zkXmtBXVyn62/gmvD7Jo=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5c84b51e7f4078aa;
	Tue, 29 Dec 2026 08:56:01 +0000
X-Mizu-Trace-ID: 5c84b51e7f4078aa
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 09:56:00 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>, Trijal Saha <trijalsaha2012@gmail.com>
CC: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 =?ISO-8859-1?Q?Andr=E9_Draszik?= <andre.draszik@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Marcus Ramberg <marcus@means.no>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/5=5D_dt-bindings=3A_pinctrl=3A_samsu?=
 =?US-ASCII?Q?ng=3A_Add_zuma_and_zumapro_pinctrl_compatibles?=
In-Reply-To: <20261229-healthy-courageous-uakari-6a3bbc@quoll>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com> <20261226165841.95848-2-trijalsaha2012@gmail.com> <20261229-healthy-courageous-uakari-6a3bbc@quoll>
Message-ID: <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

On December 29, 2026 9:29:17 AM GMT+01:00, Krzysztof Kozlowski
<krzk@kernel.org> wrote:
>On Sat, Dec 26, 2026 at 11:58:37AM -0500, Trijal Saha wrote:
>> Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
>> documentation. Like on gs101, the registers are only accessible while
>the
>> bus clock runs, so the clock is required.
>> 
>> The pin controllers of zuma (Google Tensor G3) have the same banks, so
>add
>> "google,zuma-pinctrl" with the one of zumapro as the fallback.
>
>Naming feels odd - I see no "zuma" on Wikipedia as model name, so
>probably you wanted gsx01.
>

We used the names from Google's device trees. In zuma.dtsi the root
compatible for Tensor G3 is "google,zuma" and in zumapro.dtsi it's
"google,zumapro" for Tensor G4. I couldn't find a gsx01 model number for
either SoC there.

https://android.googlesource.com/kernel/devices/google/zuma/+/eb90f286/dts/
https://android.googlesource.com/kernel/devices/google/zumapro/+/23fcad2b/dts/

>Anyway, please provide in a reply the link to the SoC patchset because I
>cannot find it in my mailbox.
>

As far as I know we haven't posted the SoC patches yet. Trijal has the
initial Tensor G4 and Pixel 9 support here, including the pin controller
nodes in zumapro.dtsi.

https://github.com/Trijal08/kernel-mainline/commits/zumapro-boot-1-initial/

Best regards,
Luka Gejak
