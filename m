Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510643;
	b=1DaugVkL6lMNmEVrIDwdhvZIlS4H0efYo5GoIvVHo522F/bsJz9pxxyOyK2Ta0LrkjhP
	 zQ9evxc2f/6FUO9djr4lCllA5qcQdeDxUxdX59yfY0TLKO6wU8ksiu0r6HzjrVNeiIn37
	 mDjpFmYEjzNfF69BmqkaYaYKL13U26vVYmkPmHc7G3wOjIVHTIQBa9vJFncU++913EvAQ
	 CLoBPv5/ukmz/OVhZ4r1uApYw8O6OB6qUlNvu7GT6CzC99gxZ/3M9z7NfyDWTYNvOZ2mp
	 Yw8EX1LGwFpowQVOcbcFuNJ2pwzueJmHYq2VFpDfuD2IXk5vXUoniHV0CJ4CT8Tzoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=R9hz+zKZzxcxpo4Lh4U6uT8hn8DChcLzMTZQO6QFWy4=;
	b=vGycQd5PX6BHGj2ce3AOG+in4TtWmUOsrXnTS2cYP6o3CrMK8LqqXC0ukEgpxQbP8vNa
	 pCca8bFWoV8phdq9dkdTBcL1AgZMB0A0JnwN7DJ3G3Id9VscS7j01cV+/WE7ypiV5cEFz
	 R0GI0xsPF8Q9IgTA1fXSk8vIPiSdRzubzGDhhnYhCiedRDVlfUY3K13gXGijgtoV98o8s
	 yFKIwtpNKjF2K/kJUkcglTR9pFCFXO69pwQZSIH/4lLKo8SYO2HvleZD6y4SZ1+RgtVsv
	 QauZwK/W24U/Ni8Yu6vQC5OA3FWmCHhMaeG4c+T9GYyBcUYou4x8Uyido4DgznPDO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qRezPb5M;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF06606A32C
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 12:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF06606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qRezPb5M
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6467305e9.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 04:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510641; x=1798115441; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R9hz+zKZzxcxpo4Lh4U6uT8hn8DChcLzMTZQO6QFWy4=;
        b=qRezPb5MN/EDEint1cYaXKVUv1dHvqN/c2ExNSoMPRApy5DngXTtWHnB2EzrJo7oY7
         DWz/bMNTkBdYis/8tI3+CqdcNtEFQ84lHMSuFmMsJ4gI0XRM32HOQ3lc3FFawLoBLrjn
         mh4fScBeIe65OghVQlF0NOG5m0UycBooQ9PUZkeLmrdgPiADN2gnOaJhEfWxNBT0x/iJ
         V58bqbRXkhX15eqlUJ7QCHZ7bT/ynjXK97TquHUhlioIR3xi9xst2riEFjPVwJGq+tqY
         Jid+Jke2W7fXEtOa8VsudKUAsCaEXmT7DBQtAhiWOmp6tC8qRvTq53bLOxHxf8edkCzt
         XKrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510641; x=1798115441;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9hz+zKZzxcxpo4Lh4U6uT8hn8DChcLzMTZQO6QFWy4=;
        b=TpPoI1CM2LHgklV07AvhLUjG5nQBw2c+zptFiPnhsC3CFaRLlNiGtSGEc0jcz104Ie
         2JcAsvhy5Si+7/wz1vGqvqDEW9SbndtCEaZphj1/prj4ahlOh0MmFbGTcGoE26vV4tv2
         apk/ENUBP2sV9sfDCvsy2PdwEUxY380nQUKOAFNpy92888ynLyTo1tD65fJ1saRiMhif
         5VqPPhtjYn5QqpevdKYu/0LFTkC7DusIUgaWCmMFs0DCAWE7w3K7pibggOJoAlf0H/cM
         EEEM32dqTFR9tq4KuhcI76QxH4MyoGy1t+91AqWEOquqsoBfSYyxmfNMXN4XNVjNsMyM
         ChyA==
X-Forwarded-Encrypted: i=1; AL+hErE1fjYQjqHvZNNYjedA4mQedDBThonLYXun5DruSTVbSow6xCSxmgZi2QKjt/v7XcxQJEsYf2b7mQlMVLb6N9Y/8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH13gTABYxWtHWfa47aSDqtkGM4k8d4oFX8hGZrKt3q9W7Dpxtq
	X1t6dbnWbeMB4fOYBtmLlFwqzBMtE5e54t8d5tldQgeBgj1IV/1LsEjrxtvLjD3tWcg=
X-Gm-Gg: AZFdTZf1NUpHcHamx07KAiEtMZl6YxkH8b7jUkF70yneluZknq1ZhTATs06pWdAu8cO
	drQbZwo/NUFvgCUrC7vxPfaD+urUOFiToBi30v/Nj0JaK1Tz4upjEqMieL6EesUL7IpdRxWwC8x
	8RJuksTBVKXIxm/J6H8DQCq0t8R6YwbJftZYvL/fu0de3/W+g4fobLNpG0X3MgaSquq6bbVCH5F
	1RdSlg5gVNzDbAP9+UoBqv+Qm1vYnxK0WA3cadcyWPHH6VCbTV+QDitfwxfry+lGvixEFsI4tOD
	S64ZYvJwMHFM+yDgC/24eba36wMT0BvfeLzv+LwriGy8qWWJL06Uh9drTtA1bn6uVRY/ZhJPGpo
	bPrObIBsCiF/20mqcZaXdW9QgXbESqodyOZK2nsM7vlXm2fmIVX/JKssS0k4OXVFnA0Sw2Hwavj
	rqGR3C4JQniSbPtZ1YSb2VhrPllq6ryRpg2NfOEBAB70wDK596kpu3Bn8cgQ7tj8tHBmrxBXDn9
	/Ybnmef5ejNTT2xJ3yQ3Y12oMFGteqvAffpTabrQdkFRv5dWX3Ei+7SrCV9qgy0HtS0YQPIftYC
	MqWhCxX9k7gg85rRS25I6jn6Ltoa4i8E0pqZvQGDDYqzqFIWyhqssWGdEsDbNg==
X-Received: by 2002:a05:600c:3b92:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd9e0d8b1bmr30026405e9.28.1797510640889;
        Thu, 17 Dec 2026 04:30:40 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm11915148f8f.11.2026.12.17.04.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:30:40 -0800 (PST)
Message-ID: <7d629d389d0862d1dc96d191d3831e74e0bfddd7.camel@linaro.org>
Subject: Re: [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org, 
 Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Date: Thu, 17 Dec 2026 12:31:20 +0000
In-Reply-To: <2026-12-09-1-daily-reply-0006@kernel.org>
References: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
	 <2026-12-09-1-daily-reply-0006@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sasha,

On Wed, 2026-12-09 at 16:21 -0500, Sasha Levin wrote:
> > In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update n=
ode
> > parsing (allow -supply properties)") refactored s2mps11 to let the
> > regulator core handle DT parsing, dropping rdata and of_regulator_match=
().
> > Because that refactoring is a large feature change unsuitable for stabl=
e
> > backporting, this is a minimal stable-only fix for 6.18.y.
>=20
> Mark, Andr=C3=A9, could one of you ack this stable-only fix? There is no
> upstream commit to take instead, since mainline removed this code in the
> refactor above.
>=20
> The same fix was posted for the older trees:
>=20
> =C2=A0 6.12.y: https://lore.kernel.org/all/20261208173114.589411-2-jbt24@=
mails.tsinghua.edu.cn/
> =C2=A0 6.6.y:=C2=A0 https://lore.kernel.org/all/20261208173114.589411-3-j=
bt24@mails.tsinghua.edu.cn/
> =C2=A0 6.1.y:=C2=A0 https://lore.kernel.org/all/20261208173114.589411-4-j=
bt24@mails.tsinghua.edu.cn/
>=20
> I'll queue all four once there's an ack.

They look good, reviewed them all.

Cheers,
A.
