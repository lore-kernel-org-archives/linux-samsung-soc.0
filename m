Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476392;
	b=X8vRahE5uR1IZxqINQkvy7oR8eG6cKojYuoUpQnx86FLuDn7wqTirFM8VSEjllxPAGXR
	 hnBf+hAABnJseuo6Pds/zJctwQhgugHhRRRxx7/KY0WJ1lNHG27wPQpTCOdLdm1nMAS2l
	 pw5tBvSksq4yg7h34k5lsYqn20lC54zWysKDiUsbbMUCQMQxc2mqNTCsWcMYHnDMMQ6yQ
	 SGokaQOuBtv9LkSOG3+pv03r0SPgqvtDPGBcCSG5refgwiD+BQqmkbe2RsgN8cryZLMCR
	 VEpDj5I0lYNVnK7wjJbBnKbdhknBhwlsfTF2scNYCccegjI9cj+Bt91B8fDSd0085CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Gp8uCT1iG/rlHqvuQfEY7Ir3kSrRn5ORvot3gS8y2BU=;
	b=Dvvwk6VRvX6BWUPF4kRqz3LxKGzFFS67uDzuGkhBUN1Nao3sY5aQaUJ43hGkBHvBmeUg
	 z/HHsajXD6F/k8T+0cXkhJ8BaAtbbEcLZPioMO0hleVRSx9DZ4sNpw5Yot56NTNg3xvh8
	 4T+BWQx1XACdM22vkLEvQ3J3wDYofxNt6ltbTaE+8CgH9CwztDEjKMYp8EShEOPLs1CHJ
	 hPJIicObAooy7qscAaCoDiecz7FhYpAUCeOh/agsCdPY3qNhuXQ+JtgIIYInjO4+4n7Dy
	 AFn6iLfL4NhHcyYrhR3J/JtNLtDmmdRW5jwOpv21+MCjIdFHxS3ZROLcAH0Bh7a9CSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="l/sBbpGA";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFFF606A335
	for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 16:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFFF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l/sBbpGA
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so6094920a12.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 08:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476390; x=1799081190; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gp8uCT1iG/rlHqvuQfEY7Ir3kSrRn5ORvot3gS8y2BU=;
        b=l/sBbpGAhYcQPpECffuNHUA2dmKu7Nzqr51zL4ua2WPJcJ74WcqBkUO/7ewqOnU7lX
         aMKddugK6dOz1t8RYLawhBvt+0oioIhB1A390NRnB46HqLOQfCwEdlO0TOfB1pGxodF+
         ekeMV5DPUUaBxHKKxDrBG5Hb4vmwLDX4N7nkIbyCPFG0V5BKmOCLjXS3+Kpb1HxGWb1x
         g0BjRMIq7SxNV5CxS+6P9Y4755L2GNnP7T0AgG60d39+CVHE967tK4gz8ML6ax3DvY6u
         rkj75j+wyZbSij/3CurJuWisU8Fai2wWyNCz4/OXEdkQHgD/+G+Rh8G2xu3NI00Usq0N
         SWuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476390; x=1799081190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gp8uCT1iG/rlHqvuQfEY7Ir3kSrRn5ORvot3gS8y2BU=;
        b=izrL6otvvKbVCkqe/hEbNx+Nw37oTcu/iUV1DmASzOB1BHUadOnTx054hZuvlFD0Q1
         xlv9fos2he84s/z0Lq4OGngZeHwG/vo2nwHN1j2iTFV0f6DyIkzvpGJGs45WzfJWieuu
         U22lae1z+TJOIcDvBE2h34okmL4byGpcthXWKzEIca8KRN04dX9clqcMSQS6a00Cxx0n
         D0YpTmhqzCovtWrqj1TCNbNPpF3RuFzj5vZxsLKOH+uKIlyVEOKqJ6oSbk5nvqe6Jqs4
         LJ3LQOScRYEDPANTBWpdRE6mQNCQFCnM6efy/UySD2LekaE0ztMOc/6mR4cFRR8ohPOm
         TISg==
X-Forwarded-Encrypted: i=1; AL+hErE9HdtPQRuH4IulVsHQn2/y+0I8SzDOAf+GwYxDQ3FJQ7N91nby2oID6T4iNxNa3ahDrelJccSFkjdXUzIQo6D1kA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyxZnXphytC3g4YEwrfRYICwW2SFUeglnKfstU5I24E71lyIJT
	Wenc0ygcOylAOvBW2plmPr2tVK0wJHii6oSGQe7jptpFcv76w+5qJKR8Ubg/2JiBrMo=
X-Gm-Gg: AZFdTZd+ADK70rBJ5bDMd7FWGBXnxVJu2tcuPCYvfGhIz+agsCnZbOE0ro14E75Nv+V
	ZtJvAQDobmMBGSwN8KNdffWbzgfjU2MvFZWm3k9hY8X3JVOmEOYXBJf6EDTGtQA4oSSQIFt1E4K
	8iqYzpnGYDkHFxCexNIEXEJQpnUktoZGpHq5C5eQyIgl6v4VuLLeClT1HJtHodF2ytHlwg8XtyW
	wnHfSwFFRZtsbMZ4Uw8M1MtbjZ8ehofRMkf4M6xwBOj2SDvkoE3LxB+7GHTgtidVOSk+1WjtSQ3
	n5i1qfPWu7tR0fnuF58PSDkiEW7IgU1bsQ63FEevcFwN7ATMF+9KfIXdTkpKCKZWFftDaLmKDmj
	81irclSnFHsf09D6xY8jVWAMNv1vY4wmiMmoP9G/MkDeQA/PQdSNhYeQsGw/Ws0EUTZeLDuVb/6
	5wWAElNdW6bHGtZCUsgDqao4Jk+YsBE1ei2Phf1jSBBVCpxOu9XVKiHFfn1z/Zjpd8FK6XmqKqv
	c+G2PI6KbaiDOAbnzNzE2JPzO/uyEVLObTaSOa6SNds20NLJb0l7yFJcZHJrexHOrblmJpx7KQT
	30GyP5/bXIcxi02SHJSWuN/AggsMOiEnFT6XeT1mlNyFAZvf9yPa4awDOBPupRh6ql73qQwsJ6I
	8XS910HSTsO+CHLXEHK+i2/QNP1RvYul798/SAa8=
X-Received: by 2002:a05:6402:916:b0:6d2:398c:34e7 with SMTP id 4fb4d7f45d1cf-6d2fef25edfmr11080731a12.15.1798476389999;
        Mon, 28 Dec 2026 08:46:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v10 0/3] dt-bindings: soc: google: add GS101 DTZPC and PMU
 power-domain bindings
Date: Mon, 28 Dec 2026 16:46:25 +0000
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGGSMmsC/3XSS04DMQwG4KugrAmy8w4r7oFY5DXTIJipJu0IV
 PXuZIpKU0UsHeXzb0s+kZKWnAp5fjiRJa255HmqBcLjAwk7N42J5lgfCAOmkDFOvaBjQUC6/zx
 Sn6eYp7FQy4010iQTwZBq90sa8tel8evbb12O/j2Fw9Zs+7HL5TAv35fkFbd/W4ZEAHUNiHRFC
 nSA4CEAJqf9y0ee3DI/zctItr4ra6VtJKuSD8Kp6JkbuO0kbyS2mbxK7Tloq7lVSXdSXKUCZKa
 Rosrgk/ZROgEKOilvkoFspKwyxSRsiF5qpzqpbpLfSVWlCd5KHtBpxjupW9nuqasEPuigrZLey
 U6aRmK7p6mSCZSMCwUe+z3tn6w3o/65mdVuo3MTdRQWQrwf4Hw+/wDwvtFIngIAAA==
X-Change-ID: 20261223-b4-gs101-pmu-bindings-9389858e8d08
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Hi,

This series prepares the Google GS101 SoC DT bindings for power domain
support:
* add the Distributed TrustZone Protection Control (google,gs101-dtzpc)
  binding,
* split google,gs101-pmu out of samsung/exynos-pmu.yaml into its own
  binding file, and
* allow power-domain@ child nodes under google,gs101-pmu.

Dual-licensing request (patch 2):
Patch 2 splits google,gs101-pmu out of GPL-2.0 exynos-pmu.yaml into a
new google,gs101-pmu.yaml licensed under (GPL-2.0-only OR BSD-2-Clause)
per DT binding guidelines. Krzysztof Kozlowski and Peter Griffin, please
provide your Acked-by for dual-licensing the copied and moved lines
(reboot-mode, syscon-poweroff, syscon-reboot,
google,pmu-intr-gen-syscon, the reboot-mode pattern, and
unevaluatedProperties).

Merge plan:
These patches were previously part of the v8 pmdomain series [1] and
have been split out here for the Samsung SoC tree alongside the
companion series "pmdomain: samsung: add support for Google GS101" [2]
for the pmdomain tree. Both series can be merged independently in any
order without an immutable branch. Applying only this series introduces
no build, dt_binding_check, or dtbs_check warnings and leaves existing
GS101 behavior unchanged. Only the follow-up GS101 DTS update adding
the DTZPC and power-domain nodes depends on both series having landed.

Link: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org [1]
Link: https://lore.kernel.org/r/20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org [2]

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v10:
- patch 3: drop optional samsung,dtzpc from the google,gs101-pmu.yaml
  example to fix standalone dt_binding_check (dt-core.yaml) under newer
  dtschema, as samsung,dtzpc is defined in the companion pd-samsung.yaml
  series (Krzysztof, DT bot)
- Link to v9: https://patch.msgid.link/20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org

Changes in v9:
- split out from the pmdomain series (Krzysztof)
- patch 1: fix TruztZone typo and trailing period in title (Sashiko),
  update SPDX identifier, order reg before clocks, use 4-space example
  indent without unused label, and collect Peter's v7 Reviewed-by
- patch 2: carry over upstream exynos-pmu.yaml updates, drop redundant
  "binding" from subject, list omitted properties in commit message and
  add syscon-poweroff/syscon-reboot to example (Krzysztof), add trailing
  '#' to syscon-reboot-mode $ref, and collect Peter's v7 Reviewed-by
- patch 3: require #address-cells, #size-cells, and ranges only when
  power-domain@ children exist (Krzysztof, Sashiko), require compatible
  on power-domain@ children, order ranges before #address-cells and
  #size-cells, fix self-referential samsung,dtzpc phandle (Sashiko), and
  drop Rob's v8 Reviewed-by and Peter's v7 Reviewed-by due to schema
  rework
- Link to v8: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org

Changes in v8:
- correct use of ranges in google,gs101-pmu (Rob)
- Link to v7: https://lore.kernel.org/r/20260306-gs101-pd-v7-0-03f7c7965ba5@linaro.org

Changes in v7:
- really be consistent with quoting in google,gs101-pmu (Krzysztof)
- drop invalid tested-by tag on google,gs101-pmu patches (Krzysztof)
- Link to v6: https://lore.kernel.org/r/20260305-gs101-pd-v6-0-8cb953c1a723@linaro.org

Changes in v6:
- collect tags
- google,gs101-pmu: update commit message footer to clarify that while
  old/existing DT are now incomplete, they'll be updated once binding
  is accepted.
- Link to v5: https://lore.kernel.org/r/20260205-gs101-pd-v5-0-ede49cdb57a6@linaro.org

Changes in v5:
- no changes to these bindings
- Link to v4: https://lore.kernel.org/r/20260128-gs101-pd-v4-0-cbe7bd5a4060@linaro.org

Changes in v4:
- rebase
- DTZPC related changes
- Link to v3: https://lore.kernel.org/r/20251016-gs101-pd-v3-0-7b30797396e7@linaro.org

Changes in v3:
- use additionalProperties, not unevaluatedProperties in patch 2
- fix path in $id in patch 2 (Rob)
- drop comment around 'select' in patch 2 (Rob)
- collect tags
- Link to v2: https://lore.kernel.org/r/20251009-gs101-pd-v2-0-3f4a6db2af39@linaro.org

Changes in v2:
- move google,gs101-pmu binding into separate file (Krzysztof)
- collect tags
- Link to v1: https://lore.kernel.org/r/20251006-gs101-pd-v1-0-f0cb0c01ea7b@linaro.org

---
André Draszik (3):
      dt-bindings: soc: google: add google,gs101-dtzpc
      dt-bindings: soc: samsung: exynos-pmu: split out google,gs101-pmu
      dt-bindings: soc: google: gs101-pmu: allow power domains as children

 .../bindings/soc/google/google,gs101-dtzpc.yaml    |  42 +++++++
 .../bindings/soc/google/google,gs101-pmu.yaml      | 135 +++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           |  27 -----
 MAINTAINERS                                        |   2 +
 4 files changed, 179 insertions(+), 27 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-gs101-pmu-bindings-9389858e8d08

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

