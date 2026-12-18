Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B15606A685
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BVIB9cys;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=byGsiygF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A44D81DFB;
	Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LsQlTvx_1nEc; Fri, 18 Dec 2026 09:47:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49F43812E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587278;
	b=m1YoA+ScJWHsZZrfpI6FWo55OPQXSn1jJIh2s2Ix/ZHG6r3x2yRNgJ9HmkWQsrQHokrt
	 HbqQ7x2QhjGQF8rLbpVLj+o/Ma9whvaV5Ssse80l/u2yLT4rGsx0gmml1cW5xDDb5YxoQ
	 P8pJcbH0jrZ24gqZxgNjqvw62tf0pYv1Iv+rFv0BqO77YhDWR98Zt840GAATET6k41ot+
	 jTJztfTcDfucrOSss9O+1T57UXmrYzzFdT43R779Qk9QQbB68BHkV7ZFM6hOmFJ+9/CKE
	 5rXKQ6ubktmOIvzLxHSwl/IUXsSybb46wcpxVqwpKwkrT4NKl/lrwjULwHQMarj4dWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587278;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8jDpA8M3iANhRJn+7qhi6tNtjMXsS0jUEpEenzC3Rgc=;
	b=f1F+hqpP8We0BNjezLcjVBdfT6phHWka7if9vSOBVMErcj5Mrkl1D+W6zh5gQsdCtZ9E
	 fJB3GFZ85/rJC2qVZVSu2SvpTNPqrxs8+WqtFAMKWmRmUMxQO2lNqroPmxxc2RnDPb1zQ
	 SMgX+Pp3aMw6dHzPkIy4tbRQSgTWG9rzYVidWiQjogkKvkOQ92AyI4u3rjvVs44+xvVOC
	 MlS/ie7Lb894wlpxnnGVInQL3he7/b5HafvPgcPrv3Rhhn0YpNHbOHD8KMQgls3z7IyTK
	 d1IGS2mYllkr3EsNMccT+wt+mQ9o8FCtnpf6amuZFkYbYr1wQS+3QkDcu/5yXPheaKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587278;
	bh=8jDpA8M3iANhRJn+7qhi6tNtjMXsS0jUEpEenzC3Rgc=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BVIB9cysMlMGfNbuqmz4l6WKRCAncdaVWF/q75CMr+7sQ4gbl0AWELvIhtqFJXqIB
	 jI1Vq7z5Dhct23KAxayzT3vZ04PJZufF+20bFxmYI42cyRosxiDzkZf+CfDH5EQGr4
	 Yxziw+D9tVVsGjQvHyT9L1XpQI/Zmch0/q0f5e0sMZxNGV0yidaJombwg46NYEJ+eL
	 tGS23h0Sy5pwfcrV8DtyrQWNObbyccqf84LbTAZtVLYGR5ozC/LA6FBYxc36zrs8YH
	 Z6Xpl9kW0HuSsrrvxxk2o8hKgeZWTDE66gj35+Z889UUFsoJpQqF2gnF5eLZhKPWtE
	 JCmeqNFOHyJuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49F43812E4;
	Fri, 18 Dec 2026 09:47:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 04CC7D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EA54E40D54
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XYAmRzr_OYEu for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:47:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DAA8D40D3C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=byGsiygF
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DAA8D40D3C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:51 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so985531f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587270; x=1798192070;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8jDpA8M3iANhRJn+7qhi6tNtjMXsS0jUEpEenzC3Rgc=;
 b=byGsiygFK2jdxOGTmmWtdAMQ/LE5m3lVAEpUPS1Y2oDOvOCfQdpbCUyFmOwyUVTX0P
 1UB8WjVqConh/nDNXIwds9sgURtNsZlUUuaROHpiAdmplGJE22a2Ib93cTBSyKJZf3hP
 p7ZKJK/rrUA1LnonQvcWMZ19AldFIgfB/T545P+2JPt6r2g8ycH10B/kbqBe7pu1TWJs
 MVW85dKhuvNTCNqmY5YUEKBCs9SyN/63NFEx7wPBoondUb2XwyL3VFREutovOU3TJQYL
 eNFh4kxd37WWMUVD8/EtK0UDwa7iSxv7qWKoDs+mp/ijfZ+UwORYR2dOEzcOEqmhDmJK
 v5rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587270; x=1798192070;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8jDpA8M3iANhRJn+7qhi6tNtjMXsS0jUEpEenzC3Rgc=;
 b=j93LRbSTXV88TIaNSmttIosQx+gFAZH7jAxS0F2LxJ/3TIW8/Fy63qITzLkRGhS2Jl
 GOaOj/w8u9ZpdsnplHDno0sIEf6xBzJ9yO4JcCUwxJ7FzYzr36yHshLC6vykV06bQ1+a
 PYYvrYlAoKx7GkN7f13URTybmQXMB41zVnYbfEeEskR692MoO1DcQfiWuLvtvSEU9KKE
 JcP/LlJRXJxsokL8pe2Y3p2MH3Lz/treo4H1F+0hYnP1cTYVyR4GPuW1YlKi1w1Orluo
 X2STTaAnT6pYHeS9fnNlwCYiCe2xpyE+ot21ad0iT7KMVrEs7/Ug6ivBUSOeKYgxNw1t
 Jg3A==
X-Gm-Message-State: AB4q+uErjak/Tblz38LxL4b2VRa3SXbUnFE9BGLaSRB4NyC/dGmaD6Vg
 L/KmG0kxJhldNIsFA1MkZQKMNRWTKMOR8DDWDXTj22KF4DMHvNVr2peIEAJYsrW+SVY=
X-Gm-Gg: AZFdTZeOcccc30wX6RigsirH8gONXweoniVK3/m/GGznibKbdmal+iCEbdjh88HgBdT
 vrbKKwGc2q2jg6rqDfutyukGT4/8Fu+aFGT66dMlDZ5YXoKXt1ibZ212lMi92c2R76vy/ZoRSBs
 4gMzEwdkBINpDFN24aBxFFZ67N5Ce/xJ8PgFgflA6Shqx9Q/lVZr2/FV0NCub6Jxbkq6Petbrwr
 ++XH2l+dmadZ5BN0aPbxpmSsN+UApWs62IaGKggfdyE8ObtQ8zUW5X529jbmqt9GqjKuD+pUYjX
 T6vSuaJSev5Kuq+KeBZ0ByCufd3AIG9s3MSchPf+QYQJizx51NehEM8/Mu0uoOrnGpcgjDkrlR+
 Jh29e+IwFwzkYwpI7n0zV5sTYObz4GquTgADJ7H+5LquETcKS7hMdgeOAfLAhpTwGf1hhzmcqg9
 3q5HEQFDUgb6I7lp+9tdvHy9wpZU2yeQjft+RjqwJa7HLuGr4dvfx8JwHDX42NKsAwVJI2FxZJ2
 cQ2MJach6rIqicl0+9H603i2pXbPtxcKqjJEmKPpnvbWkumU4nxgcNZ9ntIvok8/hJ/HaJVt37/
 iulVYbpvWVohwGIrKI1yb4GlQWPrfEx4SMWNG43ExnfDwHg33A+4YguMKijec2V2++QqfnD3QT5
 Vkw==
X-Received: by 2002:a05:6000:2997:20b0:4ed:fd2c:fdfe with SMTP id
 ffacd0b85a97d-4edfd2cff81mr423516f8f.52.1797587269922; 
 Fri, 18 Dec 2026 01:47:49 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ab0csm19637094f8f.7.2026.12.18.01.47.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:49 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Subject: [PATCH v4 0/8] env: flash: Add env erase
Date: Fri, 18 Dec 2026 10:47:47 +0100
Message-Id: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAEMBJWsC/43OywqDMBAF0F+RrJtiHkbpqv9RushjoilWS2JDR
 fz3RrsQSpEuZnFh5tyZUADvIKBTNiEP0QXXdynwQ4Z0I7sasDMpI5pTQdJg3ULdW+s0hi5i28r
 QYPAyAObCVIwKCUILlO4fHqx7rfbl+snhqW6ghwVcNhoXht6Pa3kky94/PZHgHJOqLEupDFEGz
 kqOrVMejrq/o6Uq0g0jtNjDaMIqw4hkTBbc0B8Y2zBKdj9jCStyq/LScMMs/8LmeX4DCWQYf3E
 BAAA=
X-Change-ID: 20261026-clegoffic-env-flash-erase-46d8326ae6c6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Fiona Klute <fiona.klute@gmx.de>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the missing erase operation to the flash environment driver.

CMD_ERASEENV comes only with an environment driver that can erase.
The flash driver shares the sector erase and write with save and erase.
env_flash_load() no longer marks an erased copy active (it was before).

Patches 2 and 3 let the shared code test pointers instead of adding #ifdef
CONFIG_ENV_ADDR_REDUND blocks, which checkpatch.pl warns about:

  WARNING: Use 'if (IS_ENABLED(CONFIG...))' instead of '#if or #ifdef' where possible

Tested on the Ironhide board.
An LLM was used to review the patches and set up the tests.

checkpatch.pl warns about long lines in patch 8/8, a boot log kept as
U-Boot prints it.

---
Changes in v4:
- Split from v3 as Marek asked :
  The R-Car config patch and the RPC PHYCNT HS bit fix are now two other series.
- Link to v3: https://patch.msgid.link/20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com

Changes in v3:
- Rebase on next
- Link to v2: https://patch.msgid.link/20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com

Changes in v2:
- New patch: only offer CMD_ERASEENV with an env driver that can erase
- New patch: define env_ptr in every build
- New patch: define the redundant copy pointer in every build
- New patch: factor out the flash sector erase and write
- New patch: factor out the flag update of env_flash_load()
- New patch: drop end_addr and end_addr_new
- New patch: only mark a valid copy active in env_flash_load()
- Rework the flash erase operation on top of env_flash_rewrite_sect()
  and select ENV_SUPPORTS_ERASE with CMD_FLASH
- Drop the redundant copy and partial sector details from the erase
  commit message
- Drop the Assisted-by trailers
- Rebase on v2027.01-rc3
- Link to v1: https://patch.msgid.link/20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com

---
Clément Le Goffic (8):
      env: Kconfig: Only offer CMD_ERASEENV with an env driver that can erase
      env: flash: Define env_ptr in every build
      env: flash: Define the redundant copy pointer in every build
      env: flash: Factor out the sector erase and write
      env: flash: Add an erase operation
      env: flash: Factor out the flag update of env_flash_load()
      env: flash: Drop end_addr and end_addr_new
      env: flash: Only mark a valid copy active in env_flash_load()

 cmd/Kconfig |   1 +
 env/Kconfig |  13 +++
 env/flash.c | 319 ++++++++++++++++++++++++++++--------------------------------
 3 files changed, 165 insertions(+), 168 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261026-clegoffic-env-flash-erase-46d8326ae6c6

Best regards,
--  
Clément Le Goffic <clegoffic@baylibre.com>

