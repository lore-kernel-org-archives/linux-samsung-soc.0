Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541293;
	b=3og38y/6OsOmvrPRCNd8ASL0eKMFm56ww3d+E/MYpEmLxUn1jR3mG5OchNK+SmmByBsj
	 bXQPmiN61jhBU6+LI5kZ6aavsaGe2r/Kh/IlWSDaNwPcu6eoD5NaXOVlBGNFyCPS2XDv6
	 Sg813DlGWLn7fo+JKadqBUE2XxOyFM0AXaru1rFizd4jN91eVev69/QcdmN2clS34I0Uo
	 qzJus17iyVBnc4lPjcfjezd990lJG9QbLxpv06YH3jwa2fiPvQ7gQXGgcwADnlXYv4Tu4
	 Va9O+Y51bBq9OqBryeZKvqZSABFZqvEagvDFClLBzyJ6id0Upcl7esZxZZBq7OPykHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541293;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=Q9/Wy2UyMhDJYcbzkufBOYk9wfAU9zTnRZRdP52qtmc=;
	b=BeAZ4n/6v48bVf7f7tITHRfhxeyoAnH4fMozTG6B4/miUVKJEfXQdJJQqwKfsR4z4kx1
	 YXvTKTjOFZiDi95AHEMVnYPVwxQXJh5EY6XBzAq724aSAvRuMPXeOUsWsxU4C4WFgIKTz
	 z/L0QMzRhhsK43PE9NZrsYYy2hAVRFz5juRrzwplcDFWt9jpILzwHofXe3yYFb4NgLWpJ
	 asxQ6QlbwziYYKLjHG6lbzqiMq2eu+el3IefZOC3BioF3WASwB2CQbUFkbUjKPXHrSU2v
	 NGoYTrgYV8ezUKIjfQhdUToZ9nh+LYe9nzmTFyr8wcMNI6HLzi5LRvyjIZmUju8quzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=An53TzeT;
	arc=none smtp.remote-ip=91.218.175.222
Received: from out-222.mta0.migadu.com (out-222.mta0.migadu.com [91.218.175.222])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD65606A682
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 10:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD65606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=An53TzeT
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Q9/Wy2UyMhDJYcbzkufBOYk9wfAU9zTnRZRdP52qtmc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798541289; v=1; x=1799146089;
 b=An53TzeTFDaK1v89GQdBeV4cEFqFMKVK01/vYaCJe4gjes2qK6rqf3mxPTn7NvpcOp2Ljee0
 2UwcEJwsTmhTKp+BiHgio8xWEH893kVBjmmxrPE0+rABdJM8TzU0eOe4iHo6Mt2Yd0wZGgS1sbc
 ExIMmf7c5tuB0qW984lAPVKg=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23c489b187b79404;
	Tue, 29 Dec 2026 10:48:09 +0000
X-Mizu-Trace-ID: 23c489b187b79404
X-Migadu-Flow: FLOW_OUT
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
Date: Tue, 29 Dec 2026 11:48:04 +0100
Message-Id: <DNX5OBUCC0OC.2HF0Q9BERU3S5@linux.dev>
Cc: "Sylwester Nawrocki" <s.nawrocki@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Linus Walleij" <linusw@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, =?utf-8?q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>, "Tudor Ambarus" <tudor.ambarus@linaro.org>,
 "Marcus Ramberg" <marcus@means.no>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro
 pinctrl compatibles
From: "Luka Gejak" <luka.gejak@linux.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Luka Gejak"
 <luka.gejak@linux.dev>, "Trijal Saha" <trijalsaha2012@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-2-trijalsaha2012@gmail.com>
 <20261229-healthy-courageous-uakari-6a3bbc@quoll>
 <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
 <9491bbdf-4022-409e-90b4-4bfa57f3f033@kernel.org>
In-Reply-To: <9491bbdf-4022-409e-90b4-4bfa57f3f033@kernel.org>

On Tue Dec 29, 2026 at 9:59 AM CET, Krzysztof Kozlowski wrote:
> On 29/12/2026 09:56, Luka Gejak wrote:

[ ... ]

>>=20
>> We used the names from Google's device trees. In zuma.dtsi the root
>> compatible for Tensor G3 is "google,zuma" and in zumapro.dtsi it's
>> "google,zumapro" for Tensor G4. I couldn't find a gsx01 model number for
>> either SoC there.
>>=20
>> https://android.googlesource.com/kernel/devices/google/zuma/+/eb90f286/d=
ts/
>> https://android.googlesource.com/kernel/devices/google/zumapro/+/23fcad2=
b/dts/
>
> Trivial search or Wiki gives you model, no? We don't take downstream
> namings which are completely different than upstream. You must align
> your work from downstream to upstream, so to GS101.
>

Sorry, I missed the model numbers in the table. We'll use GS301 for
Tensor G3 and GS401 for Tensor G4 in both the pinctrl and SoC patches.

>>=20

[ ... ]

>>=20
>> As far as I know we haven't posted the SoC patches yet. Trijal has the
>> initial Tensor G4 and Pixel 9 support here, including the pin controller
>> nodes in zumapro.dtsi.
>
> No problem, this patchset will wait then. pinctrl is unusable alone and
> there is no benefit in maintaining drivers which are unusable.
>

Makes sense. One of us will post the SoC patches first and we'll link
to them in the cover letter for v2 of the pinctrl series.

Best regards,
Luka Gejak
