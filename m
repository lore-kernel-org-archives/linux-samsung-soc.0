Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816728;
	b=DZPgRuVKupPiOBBJXXH+CpbhK0f3rGEywIqxpsHMEdgTBYLj8Yb1Ij0jBxpb9RYlYKM/
	 /oLGsqlF3JqeAswr5fNsq/2fGexp0XpIViQ6Q5TJ/Rs8DpXjpWmGB1D2ggPt76poBZU1l
	 GfU9kokrJM6DUcdg2PGk21brRMWPOS62N/twM2/SPNA0hz8GzPbtFv9Bt+O4+qkeGubq/
	 o4JXfe8sgW2DrCHqnBMjX31VXsTQ6f/I+oDOm5C9WfJ52iysqoM4w7VFEudy3H3xiINeS
	 QNgmrI816E07HuDfhxRsIc7mVapTgnFxt2PtRrut5V3dBIM24qN26pI6KLdI0MIDdjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2z4JfhnkaNuRTuZ1P+kKdGcVnP5o+uq6Z4MR4JWV0Fo=;
	b=1uCEKMSR43KR6qVWelXXLD94hJvb2PB9k45KryVgHprPaQlBvWUArfuW8pa7TyMohXis
	 uQNSZayBivM3q+GYiQnNsJ6gRRhJfq52/GHIZy1dudR4NDKKAAcjOoLytAnbfs0Tw3Q21
	 BGNQ5BG4EsyQeZow2Np+e0zlxzlvFumbjmuC8knL5oCkGLq2eaFhkblygBcDeN25ZVjhN
	 jO5UajWjikdRayBUb0wSGcM3P4/sUKRmGbnnMJISWiriJnDHfuGE0KnQSPHRlmLv1Eh3h
	 sXcKMw3iDzGBQbQIJnXQ/KInsOngvsJ5p/C6QCfrAfQmwj/PmewSGt5mlGCYSeJS53w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sZXtYY9B;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB658606A685
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB658606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sZXtYY9B
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so5191375e9.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 03:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796816726; x=1797421526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2z4JfhnkaNuRTuZ1P+kKdGcVnP5o+uq6Z4MR4JWV0Fo=;
        b=sZXtYY9Bp5FYzbhVeZyg8h/bUVn9ua43zM18MWBIxx/FBE3e1ZusS3kErYinPD+3Hj
         wqIHUcLZzIXG4ZRbhpQeNjWP8S2+J2WQVRJciK69XGHaN7IBZQ5PhKA+0sDCzXq0fFuv
         dPT/Q7JAOYH3TZWad5ew66J/aOo6HfAnVt692SqpOfdxMZtw6hm/zEJcpKEa3z41ICFC
         OwkAZHjtZz4yiccu7H/bRNQi/XFAAZTv7+NW2b2W+eMmZ0qbfQfWO6cNHS5NlcwRH0sY
         EFWXI2j9c7fJHHkREOvGTrrsxMV+OqDAbjoLanoIuKFYkc9wdgq/8UuucZLYev2gBbNm
         ManA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816726; x=1797421526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2z4JfhnkaNuRTuZ1P+kKdGcVnP5o+uq6Z4MR4JWV0Fo=;
        b=ZuvZdsAtRMR5e1NpS+Gm0MXjEYIsf0/fyVXyr2nLu2mzEy5N9ULy2Cm4posUbMaj/s
         +DKdJfuc48enEeUCHefIh69TNPOPrnuFwCdy9UNHcNNTrXrxMQdEE3+nii8YOjqbzHNv
         2FE8+hNTypWpGXzNNjBZnjAarGmNO79/6HZD2rTD+niCw7YMu95xqT6FSGuKbpVJ5UPj
         0IWSWw2VDQkKHaNdZEuptcCVBBcnFeRSwFTwG2SmkRCCGTJiKvo6ZnWQW0L12dpCdXPi
         eShBudM3rZ/Q3e0ONUHKeX11DGbPedGqAwyASi0oqWKDOF+ULciRU/tQoO8J97Uvt9E2
         6WTQ==
X-Forwarded-Encrypted: i=1; AL+hErEk+MO9L64gFshxDo15CSWSjGIb7316ID4oWFI6x5n8b7+xZ345IJs7g3VpWRLtM1ZUDl3ORwYGWRrtw35iHP7KYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+aA21bLdOogfDcuFusXzPEA4FO9GqtW7PTxiMbEyw3XIIphi1w
	MhTuLJG22xCSIL07yBl6iiluIoDAoN5NPhbAx9qoCDlTqVHchFta0kQutxciSMZpCgo=
X-Gm-Gg: AZFdTZfXI8jWhWutgpNPFXR0e+ZSzOWqmY8nZFIDEz7v3Cy7F6S7vy1aEOMB6VCOPRx
	NjCprxIQ48L1Ogr5wGCJipuTTD1xYNUfvhJrQlCMNR1+A0P14xgOPXQwDSLvniWtt7nIKGEJUSC
	qg/lpknuJXlJRKkiXOevWjOiaFF5mq0gWiBGRP62AcQKy8OLmC4kNZqXy1llHIYxsp3MyFeYG6f
	DXTQ+wqlSQBpuLe7G/d6RQl+05pv52yv46x04k9Pj/lbssKQzcRwNx7y7ZT0BEwSop66/wCAVDV
	sMAqIEcS/6qE6KKLNDQCNtllXmgEwgUSs8Hgjg02azxR2F6kvynIe7EM8+jnpKQ6nPqqCkk1M3A
	2it+Kol3s3e53dezObVt8qM2ix2thWz756itZVlc0FNWNcdrEvN2kUVaTL0ALnVApvJOPKuAMLZ
	bE+N8k1GdnlBujDz1OlyP1qdx2fRJl20jGZQ7A4xLgoYAktS0aor2z+TvSxaBq08SF2cOh3S2v0
	FSKvBsBadvGi2ek1mWqfYXlyYuFlkI0VrX+mRrHLufwB6uOD0EYth4nwBi4i72Cx0aQQGcRiGyJ
	pGJmMraQ3ZRc3Vx3jNU9fDME/Aoe8TiyJ0kplA==
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr47821955e9.30.1796816725945;
        Wed, 09 Dec 2026 03:45:25 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm5804481f8f.43.2026.12.09.03.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:45:25 -0800 (PST)
Message-ID: <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
Date: Wed, 9 Dec 2026 13:45:22 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Doug Anderson <dianders@chromium.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>,
 Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski
 <krzk@kernel.org>, Subhash Jadavani <sjadavani@google.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
 <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
 <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 7:07 PM, Doug Anderson wrote:
> Hi,

Hi!

> 
> On Tue, Dec 8, 2026 at 8:05 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>>
>>> +  The "host" of an MBA instance has full access to everything in the MBA
>>> +  instance. It can access its own private set of "host" MBA registers, the
>>> +  "global" MBA registers, and all of the "client" MBA registers.
>>
>> would it worth to specify that the global registers are read only?
> 
> Yes, clarifying that makes sense. In hardware, almost all of the global
> registers are read-only identification and configuration registers
> (version, mailbox count, per-mailbox buffer sizes, etc.); there is a

Can configuration like google,{tx, rx}-queue-payload-words and
google,rx-payload-words be discovered by querying the global registers?

cut

> 
>>> +properties:
>>> +  compatible:
>>> +    const: google,lga-mailbox-array
>>> +
>>> +  reg:
>>> +    items:
>>> +      - description: Host registers (not accessible to client)
>>
>> why an AP-inaccessible host region is described?
> 
cut
> 
> Since these bindings explicitly describe the MBA from a single client's
> point of view, I'll drop the host region from `reg` in v4 so `reg` only
> describes the global registers.

sounds good

cut

>>> +      google,mba-queue-mode:
>>
>> so google,tx-payload-word implies google,mba-queue-mode but
>> google,rx-payload-word doesn't.
>>
>> Would it be cleared to encode the convention directly, e.g.

cut

> Does going with `google,tx-queue-payload-words`,
> `google,rx-queue-payload-words`, and `google,rx-payload-words` sound
> good to you?
yes. Unless these properties can be discovered via the global registers.
 
> 
>>> +        mailbox-array@5240000 {
>>
>> mailbox-array isn't a generic node name. Shall we use mailbox?
> 
> I guess? I don't feel super strongly about it, but to me it feels
> weird to call this a "mailbox" since it isn't a mailbox itself.
> It's just the overall container of a bunch of mailboxes.
> 
> Do any DT maintainer folks have any opinion here? I guess if I
> don't hear anything I'll change this to mailbox@ as suggested.
> 

yeah, I'd keep mailbox and mention in the commit message that the
parent isn't itself a mailbox provider.

> 
>>> +            reg = <0x0 0x05240000 0x0 0x00010000>,
>>> +                  <0x0 0x05250000 0x0 0x00010000>;
>>> +            ranges = <0x0 0x0 0x05260000 0x00020000>;
>>
>> if host, global and client regions are always contiguous within
>> an instance, we could have a single reg covering the whole block.
>> Is the layout fixed?
> 
> Two reasons to keep the parent `reg` separate from the client `ranges`:
> 1. As noted above, the host region is not always mapped into the AP's
>    address space (for GSA on Laguna, the AP only sees global and
>    client).
> 2. On Laguna the global (64 KiB) and client (4 KiB per mailbox) regions
>    are contiguous, but individual 4 KiB client slots are
>    firewall-protected and may belong to other processors or security
>    realms (such as TF-A, GDMC, or AOC). Keeping the client space in
>    `ranges` and giving each AP-accessible sub-node its own `reg` means
>    Linux only describes and maps the slots it actually owns, and avoids
>    overlapping parent and child `reg` windows (which would conflict with
>    `devm_of_iomap()` claiming each child's resource).
> 
> With the host region dropped, the parent's `reg` will just cover the
> global registers (`0x10000` bytes) and `ranges` will map the client
> region.
sounds good
> 
>>> +            mailbox@5000 {
>>> +                reg = <0x5000 0x1000>;
>>> +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
>>> +
>>> +                #mbox-cells = <0>;
>>
>> direction isn't described for non-queue mailboxes. This could be
>> doorbell-only, variable size TX or half duplex.
>> google,mailbox-mode and google,payload-words would work here too.
> 
> That's intentional for non-queue mailboxes. Unlike queue mode (where TX
> vs RX changes how the controller sets up virtual channels, queue
> tracking, and IRQ masks), in non-queue mode the hardware is symmetric
> and the controller driver doesn't need to distinguish between
> doorbell-only, variable-size TX, and half-duplex with 0-word RX. The
> client driver passes the TX payload size on each transfer, so the only
> thing the controller needs from DT is how many words to read on an RX
> interrupt (0 by default).
> 
> I can add brief comments in the example above `mailbox@4000` and
> `mailbox@5000` to make it clearer what conventions they illustrate.

sounds good, thanks!
ta


 

