Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841473;
	b=ehwb/SJYDGSS0UJiMCvjVrAGUA+xsOaGVmVCMc82W+QFWa7pPwbQqWuY5rAhMv3wvxqQ
	 AFR6l2ovrR+s0X3ZO3FtQ5pMGdN20rZ3XhGhmnqsvShDUvR4ecr8poCDlUnYg/XTaFaCp
	 RvL+DBY5Glhsq7tP4G5Px4kAOuh2Fh0bDDsxwx9wBBQ+dXaFPgH4r7Fk8rqhnjZqbJWqN
	 e6nnq7+/tA9+UL80kOLQVFgiVSPZMqv5nXGQmudB5FrvAAHH70Gcgs95PppnRvumAd3fV
	 kSst6HftMgilG7mTZuwzaYaudQqsjjC/FjkL/YRGuph/OBdKXj/9A1qxN0BcMIrCyHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
	b=n3fGBbVf3qJ4emCeQKEaCazbllhekj4F4SXsr9mXc0RlLbHZSRsIET71S5TSAI6JgBE1
	 ejeCDvDpa/rajd05tNC8iYoWtab/K5dChFqX4nezf55FDA8oKB6CeFZGgGQqibcSgkOS0
	 aw2RfPmufOG3fORAir0E/b3lzvU9+38LfKlamB/iErRxYZScgyDLVKt7UJDHEHzdMriJ+
	 a7H3wUsgnkWGTz/phuG8QdqwIk/O/dUb5eGhtVnjEjvwLGPXDMUMNY17rp6is4CLBHS7H
	 OGYrintMZcNY8tb6mlKtmNpLNFUYlTWY/k70cWgSsMgCSpqT/4+s48LdghFCmZHFPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SRPizI2g;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B12606A325
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 18:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B12606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SRPizI2g
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52640e8b95so241830166b.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 10:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796841471; x=1797446271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=SRPizI2gbHEginn2SAcNscpmVvbpAkdh4H8TW/I37JAHFxh4WDL7KWfVTUBwYKRdCG
         0KcgVLnzUysArde2Xgb1vFE2XXlxzVAN94lGKYq+CqtMvLKJHfjkxDeYwHY2A2iG75aH
         ja8+O/gok6sEh2cDHRESyh0otmf6TCIXC5kzk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841471; x=1797446271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZyHQg4zNhOepJ3yqqXIcqLXl/dWkCBgQL49t3k3bBPs=;
        b=nnZzw3V9M11oWHoQrQzodstn9ZTFBB5UJZHyPRmZQH1yhQ/c2pLQ1xcwmsZjdEmseG
         a4XY+BrCJw5p8NL219Ujb1GvS1/ebHqLhlz26N7EiMS69GMHL/+g88Uux54CHhQ0m2bq
         C3auEErg5y54sRWhcFdNiu4UgH7fQnjL13E40Aj1sMSquGmr4LKCD6ToNrDNVNYsNfGs
         pHhYqmvFYnGp3IiCoZieCyFCM9kOziKvQWW/rHHL3UF4bOJjNB4xkYl1R5vwbrm5QmgQ
         BqnVObeKytYTndlk6m5aSZ4GOO8RgFdHWOXlYh3VYAthzzjJGNaWXUUw6odEiPj2um6o
         UBQQ==
X-Forwarded-Encrypted: i=1; AL+hErEjAeBj6uwMd+ABY/YyL7WbaHRsNU+O9LNz6dZji1e0V93S89igjYWHLrU4jN5w8uh74L5Oy8AShA5KfMRDMQLgpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDJDCQbh69bA9i7NdqvPb/AITYGjKvDPhJstP05+QFvxraytKe
	7UEpEvqdutuHA+l1BcDJrIV9B9wi8VVbTFYS0xS6pWSpCz4edf7C/rhr0N3H0YK430LI6dr1Z10
	szQS2Vaol
X-Gm-Gg: AZFdTZfAUrxTZJoagtKCq9KMZDLHnP/i4wqddCi8SqmrOGlcROr8VC7iGxs76tgmCQ0
	MWBuQTB2obtybnx28iDS+ruo28DyUaUXn+chkTS+EN2+msO7m2f1pF45cx8uN2TqCKTEZ/D8ZVJ
	+01jOrN4gl09Ww/Difm2C0xIjyWF61UnTLxz6/H/V/+3/dxvCVGYZ8aplBqoDje7sXU6scMFWCC
	DkZt7OsQjUO0mK+XPYpCbMSBQAG50ZQM0t0wmJZLVOcQgXglzJiwxdW1SZdG/W/6xQYkFXCmjuD
	1HMCwfRXd73/7Zo0POXBqbfIh9DaKRkAzZkJZK4jQCUVsTOlEL03Kcx78f6TkbmnnSnNZRGPrum
	D7ifcqhs3OK/vmorCTpgesxrcSf0AsYl3FWGFBxXEBlFrmpkwQImylb/i9RDjDWAcISf5RLCGRc
	v7IDwAJFkkjdopnZ+Nxjwf3ZSTmwYoG7U67UHYtN3hpzypLNqqmNknenHZkxCdv0f1yitMW+osO
	ynabH9WZX4PXMjCplb1/Zhn1ExZG0wkfzxHJX02k3iYnFypFn2GcIZa3nl8DRGHBxW2gQYiSpqi
	IcgyW/8JYnYS3DrUjSHZJCW7sSm6SueEnFl11Bg1X1sJfBI6LoexXlu9mE/ncu6PU1s=
X-Received: by 2002:a17:907:96a1:b0:c52:5fd7:6fd9 with SMTP id a640c23a62f3a-c55962905eamr297795266b.41.1796841471258;
        Wed, 09 Dec 2026 10:37:51 -0800 (PST)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com. [209.85.221.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7b55bsm102253366b.66.2026.12.09.10.37.48
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:37:49 -0800 (PST)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso788003f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 10:37:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLKtZtqwO2gaDe8E3s7tRWahnGvVp+nd7H3/Li6XNY+Hk2WHUUMoDopupMgJzUSQeNgPPn8zmXIGm5XYpxhlot7g==@vger.kernel.org
X-Received: by 2002:a05:6000:29d9:b0:487:b50:101c with SMTP id
 ffacd0b85a97d-4e040259e0dmr5289829f8f.5.1796841467707; Wed, 09 Dec 2026
 10:37:47 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
 <14ece239-497a-49ce-8d95-d789432aa142@linaro.org> <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
 <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
In-Reply-To: <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Wed, 9 Dec 2026 10:37:36 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
X-Gm-Features: Aa3M54r4XwUYSo7zcH_F9eUjrrHhL6iI4J0m-OJ2qN3bkLIhesvRX7W_gHkpEaQ
Message-ID: <CAD=FV=WJ2u4TAqfSbEMeAWXZ85W3h3iqpw1ztn+d8cJVVN8k0w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Subhash Jadavani <sjadavani@google.com>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tudor,

On Wed, Dec 9, 2026 at 3:45=E2=80=AFAM Tudor Ambarus <tudor.ambarus@linaro.=
org> wrote:
>
> >>> +  The "host" of an MBA instance has full access to everything in the=
 MBA
> >>> +  instance. It can access its own private set of "host" MBA register=
s, the
> >>> +  "global" MBA registers, and all of the "client" MBA registers.
> >>
> >> would it worth to specify that the global registers are read only?
> >
> > Yes, clarifying that makes sense. In hardware, almost all of the global
> > registers are read-only identification and configuration registers
> > (version, mailbox count, per-mailbox buffer sizes, etc.); there is a
>
> Can configuration like google,{tx, rx}-queue-payload-words and
> google,rx-payload-words be discovered by querying the global registers?

Unfortunately, no. They are a property of the remote firmware. The
global registers give us the total amount of memory present but the
protocol agreed upon by the remote firmware and the local processor
decide how that total memory space is divided up into messages.


> >>> +        mailbox-array@5240000 {
> >>
> >> mailbox-array isn't a generic node name. Shall we use mailbox?
> >
> > I guess? I don't feel super strongly about it, but to me it feels
> > weird to call this a "mailbox" since it isn't a mailbox itself.
> > It's just the overall container of a bunch of mailboxes.
> >
> > Do any DT maintainer folks have any opinion here? I guess if I
> > don't hear anything I'll change this to mailbox@ as suggested.
> >
>
> yeah, I'd keep mailbox and mention in the commit message that the
> parent isn't itself a mailbox provider.

Sure, I'll change it to this unless a DT maintainer pipes up and overrides.


-Doug
