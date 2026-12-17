Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520352;
	b=f2h6MFIV8QOnki1wsY7ZVB8ai0sd3Ucl4zl/p7dTPCIxc25zhMvbaetN4+H2ie9TQYLE
	 J/dFV8uYziZ5cAbPKXKwRp1TUEiuEwdRS5pCYjqUE7l8Cq11dYJdtPGVdgRLo71DSB1Hb
	 ZhBRRJ64hlG1365jYySISVDiENydKHlthNPvfW2aDoieB+RB9oR4a89lYyPdi4I0SVSe2
	 2phNn4aQeBPS/hy5xjq3Y/6Edi99rlNLyfmwFhF2Q/6vhm44ykggp8f01vej9zSLSsZ0V
	 Vpvuy55db4Od9njuaxu5tX/qap6dBw7FjzYAxnS+ut0ZcQmy54brxntQnNrW0doJMNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520352;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dxlGVbyqD+EtSwi9656FIEXNX/jh6LAPxtQdPoEPqPU=;
	b=sUMTSRsuKpTspYWJYzGeHiz04vBl81zgNA2sCmxfd/xqiZ1LDP5QHMEj5Wwxf9RBtTYW
	 6Z67CoNtvVSM+x9PhOytG3gxsujI9Hb5izPM5Ik17p68+pVgPnCIfzoItaSH/RGhbKFLK
	 KW5QvsBrP2+Do/RJf08UQfs3SWJFsNTWzAmaTsHVRua1e3AmA8hvwBd+CgkKLKF/xHyXF
	 CHObD+oNwrBgf2u6EBwlKQZBsTz8Jw+eZrFb/uWDaa+q1tG9NdGgqQa0PJ0/dz7f4X7oH
	 0MQq/13aWL2UjQMsydvkd0a6h5GF8ghQ1niNvrUCo0tYuzYNSx2myESXo04qOU2QAoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSzrKb86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D45606A31D;
	Thu, 17 Dec 2026 15:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSzrKb86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9D81F000D9;
	Thu, 17 Dec 2026 15:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520352;
	bh=dxlGVbyqD+EtSwi9656FIEXNX/jh6LAPxtQdPoEPqPU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fSzrKb866lwAMoGA5igQww1gTUJZV4A6Y4JiuvO+gvpl21pYbAoiXBT41pOMMvbsV
	 nloU3FEWe2s8hWxWttaWZYxhMNwJNxDEri+WtC2eqthtcIX5c6v9qYlyo1rF+/wGO/
	 0uh6t76crwSUKoQskr75xemN0QIK5d1PnFb4OEfObNnp5PnFDjLq75g6SkrI0irTCV
	 4ISytcAoOO7zVyRg0TnwvR6X/ibgLzTlJZnvagdfMWF8XMGNqcWmkE3ogtpz5cmjYh
	 5Y7rtPzrIibbi0O4a1NpMUiPqq1mbXq9sxzoiNQOiY+kvlkV5T+ox3o8cnp+b+3zmN
	 1AKIYbwjQGWSA==
Date: Thu, 17 Dec 2026 09:12:30 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Douglas Anderson <dianders@chromium.org>
Cc: Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Brian Norris <briannorris@chromium.org>,
	Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Lucas Wei <lucaswei@google.com>,
	Joonwon Kang <joonwonkang@google.com>,
	linux-samsung-soc@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Subhash Jadavani <sjadavani@google.com>,
	linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Jassi Brar <jassisinghbrar@gmail.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: mailbox: Add Google Laguna MailBox
 Array
Message-ID: <179752035046.166709.9021499022816335159.robh@kernel.org>
References: <20261214193959.1899277-1-dianders@chromium.org>
 <20261214113855.v5.1.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214113855.v5.1.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>


On Mon, 14 Dec 2026 11:39:03 -0800, Douglas Anderson wrote:
> Introduce bindings for the MailBox Array IP block present in Laguna
> SoCs (AKA "lga", AKA "Google Tensor G5").
> 
> Note that the parent node uses the generic "mailbox" node name even
> though it is only a container for the array and is not itself a mailbox
> provider; each child sub-node is an individual mailbox provider with its
> own `#mbox-cells` property.
> 
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
> ---
> 
> Changes in v5:
> - Add convention-to-property mapping table to description (Tudor).
> - Add maximum: 0x1000 constraint on child reg size (Tudor).
> - Remove blank lines between properties in the example (Tudor).
> - Collect Tudor's Reviewed-by tag.
> 
> Changes in v4:
> - Drop redundant "bindings" and stale "goog-mba" from subject (Sashiko).
> - Order reg before ranges in required (Sashiko).
> - Clarify that global registers are read-only for clients (Tudor).
> - Drop client-inaccessible host region from parent reg, keeping only
>   the global registers (Tudor).
> - Constrain ranges to maxItems: 1 (Tudor).
> - Enforce 0x1000-byte alignment on child mailbox node names and reg
>   offsets (Tudor).
> - Drop redundant default value wording from google,rx-payload-words
>   description (Tudor).
> - Replace google,mba-queue-mode and google,tx-payload-words with
>   mutually exclusive google,tx-queue-payload-words,
>   google,rx-queue-payload-words, and google,rx-payload-words (Tudor).
> - Use generic mailbox@ parent node name in the example and note that
>   the parent is not itself a mailbox provider (Tudor).
> - Add comments describing the non-queued example sub-nodes (Tudor).
> - Update copyright year to 2025-2026.
> 
> Changes in v3:
> - Use core.yaml# instead of base.yaml# for $schema (Sashiko).
> - Use 4-space indentation in the example DTS (Sashiko).
> - Require both Host and Global reg entries for google,lga-mailbox-array
>   and drop "(if they exist)" / "(not present on newer IP blocks)"
>   wording (Krzysztof).
> - Document the 0x1000-byte stride between mailbox sub-nodes and how
>   each offset maps to its index in the global registers (Jassi).
> - Expand the example to show a mailbox array with sparse slots and
>   mixed queued, non-queued, and doorbell-only mailboxes (Krzysztof).
> - Enforce that google,mba-queue-mode requires exactly one of non-zero
>   google,rx-payload-words or google,tx-payload-words, and set minimum: 1
>   for google,tx-payload-words.
> - Move the binding's MAINTAINERS entry into this patch.
> - Fix typos in queued RX/TX descriptions ("fixed-size" and
>   "fixed-sized payload" -> "fixed-size payload").
> 
> Changes in v2:
> - Rename binding file to google,lga-mailbox-array.yaml.
> - Drop generic "google,mailbox-array" fallback compatible.
> - Add "google,tx-payload-words" property for queue-mode TX message size.
> - Remove unused labels in DT example.
> 
>  .../mailbox/google,lga-mailbox-array.yaml     | 271 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 272 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

