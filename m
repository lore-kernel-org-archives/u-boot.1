Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B005F606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QKkD90dg;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EH1pchCn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1AD440553;
	Tue, 29 Dec 2026 21:26:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RNvCsCwKXnfM; Tue, 29 Dec 2026 21:26:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ED7DE4052C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579595;
	b=DjUOfhXjB9ZgsQ74DRkB9IDfUie6zP2IwZG8UN06jhRcKOom59ypeBggCDR2qzsAdZgK
	 PwE//A05HK+kHgd4UkdNHJCZTEz9CP377eo1Dg5hDPzAG48qPY/wFAOf7l6WfgppRHs20
	 RJrNLqFYP39AaC52+w1QYQPENjeLStiJT6ugb9PyJxUpHWPkHR4VzKT4al07F/NgEBqb7
	 x5Pp0cBo0Cvl1fTqDgPZkeyjvqaEnzdE+GL3+SG6Ub/Uj9xBy2CStFZd0Mb5B1RBA2+2p
	 nrLKr0nJlTeb5+trx5G4e57UFOcw2Lm7wwbmL/JRjOcQzt4k8GgcVvETUvYkJtmEiKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=tvbXZnn27L2pbUbWTmn7zW6O3YpLAVl1Gqt1SXklT80=;
	b=dhISCF+MtJbagI+WGU005MITw3jnId9Go6QzHqNQ5Q/BHqv2pc7Db6fWy8niU15WhuPH
	 1ePqHG339VoSOubn47JVbTsK4+r4SvRlTzoeKypXryoTxuyf8COYHhiCs6kZ5RyjkK4Ie
	 dc/YIUS33Fdrj0opxKaOZ8obYhKFMX8DziTWf00GsQx+T822f921TYFFqPMdB5zOp+a5j
	 xXyTz//Nl05p3g8h4YOS4EQDvA5GXH91Le4dn90SyX/IYl5dPlkDXzYhVfiEHB1MYL6Ec
	 mUpyoE1zCII4+yVxbXnoIGo9t8R2K4LPIhdmjvCKaviUPYYfzXFd238xZPitTIjwY1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579595;
	bh=tvbXZnn27L2pbUbWTmn7zW6O3YpLAVl1Gqt1SXklT80=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QKkD90dgQjNcrdkEFezHzYfzcfUMCnO65rMBu21DsKrfH1dXIKdUAXP6TqwJTAjfv
	 Q7EC6if0uAJSS9fuG104P/svUgfKDwWxiceYe8ntVM9RLEUQA0QbrY+qwsM6DprHvV
	 HNzkzhLyAYNcAHW976KcQdgR3NmzygMSlSHgdrqSn+0AKmILrKxBF7SxvD3jsV2O5e
	 hMsBPYE6Cu3I8flEr1vHU5k2Qfd2dveDvCngNA+dG6yeb0VwmHXu3Mwfhymau3EP2Y
	 1vnTcEA3ZAn9LxpaDFIrKBjNmQRhCbJp5JjiYR+Z1CRP8CM/7wyNvXvjmqqVO1Ccsn
	 6a7nNsd+DSt6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED7DE4052C;
	Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 768F9DA6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7434160697
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GFlLD6AXUZmH for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EFB4960687
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EH1pchCn
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EFB4960687
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:29 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso4850221f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579587; x=1799184387;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tvbXZnn27L2pbUbWTmn7zW6O3YpLAVl1Gqt1SXklT80=;
 b=EH1pchCn/snbEdFWCjVXGBs7KMRAmRka+S562XNC4iBEeo8XakWuBsAx03sRsYK6iY
 BAbrl2beC4MsqoxrxdmOaHSsXqS690itBuhIqOk3bnJMqVk9XnFtJfN+E4gYbH5IsA0q
 Wt1YkXJhEdhGGTUrrW87W5EAlenpIr0jaFZJpnjHx7hdgeeDwj5alon+h4Ihj2QNSW75
 MCpW7JCm9z/Me+cQrC8LuPvIbjNJXiQz59HOy/jpEtVzN5f7DmUHLjGcB7EuP/qFXvJc
 9gnp/QkX862HhhjF3cnaLjTLcBC3mGEErzR9mR7KC4YpFYWpxx1g5Stl0YGy0yqh1WPS
 xVQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579587; x=1799184387;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tvbXZnn27L2pbUbWTmn7zW6O3YpLAVl1Gqt1SXklT80=;
 b=Aoax2BB8yvHSRNhGU63lFjycEH+sBAKPtcJhreim0AyPYvi/XUl9GP1cFERxe5CwQV
 vetor2tIE5065cJ1M+iDDa2CM5wmliKDEp2BVsrkO972K3YT7oiBkHojySfPVfSOwAlt
 kTPPxljMXqCUqJCrpZEqCqpGZdR+XfARqOYFfTo6EaGy8oj34BS4MggyEDxLmpdF3ptJ
 6THo7/BdFTRLcqfADTGevvIJo9F/zrk+oBKzi7w3bcVQIjWZ68W8DTg8FoTcLHAW+qwS
 /+zlCEYorgpDqiYYA66Qbfp9J3z2StMaD4mvJvafpAeg+IobaS6NXw7Zd0nTO8tUHt+r
 Z3wg==
X-Gm-Message-State: AB4q+uEyuPzFGbOFR4V9arN1yRO9r1QhH7cV++tOsYa6gI8TgGvvNQfh
 DUMEZ7kkNK+gMRhTSOITHF+uGbmgntVnQGvSavsrULuf2BnI8yfysfwwXIQsvfYapKFtCrdRfN/
 yIIz5z9Y=
X-Gm-Gg: AZFdTZdLxd+MpbyEiWxegwDfcajs9uJyZHvMp72XN8nNaO3+c9GYN2PbE+ftSugekZQ
 dQE8iOZAzbiiNbUChmRYZjLYy/J5MZWo/xVO7bH3odAZd0rCjIS9NXJCR9JXTFNMvzlcXzqPCB+
 oqOtxx3xMJkO+lvR9yA8gI+n74DvxNLsRl9almhHbaNogJ18OvwuAYvdMEggqSKA7qLrr6RaDQr
 FoQyAoSHGC4G1zmlR+KLxLa1WfPaMLEhUafpanoXYyzuVqMuTSrQI0uQQTZhLYG4DahW8JaQ4ka
 za/bDc6LFXnEvN189gGXt/cXp4wpYCKsc3cCChJFwIYu73xka5WqWJD+aorKoDeLbYuCW+WTaDs
 LmxkfZ6RW6Sr2E1A6/k3IjHR+mnXjl8YtsQFmivfmakDzVqW17kVUiMYppSKyqAuo9qA81RtOuM
 3FOxiaDqFfphYtAsvxoEm+c9AifEf8wa7fFQDnpeHGIXioS9SgeeaWHHUae9grDvdcfmQkOCVB1
 xq2Kp3IQ+ooDV+sYvWY4UmQavoiUX8S0MjQJ47z3pLz1fr8XIyok2JBcoVaAMuS3c2shNp4HtDl
 98TkQZTqlgaNx0fqG0UBV9B0L20MEdMDWvHqu12artdLE+LPA1LSFPP1HIRuLoeFKcOGEFpTHE4
 MtXVgkq9/LlKSlXnR2FBLUL65fFuQSEYHoh5QlgYC
X-Received: by 2002:a05:6000:420d:b0:4f1:5e0a:4abe with SMTP id
 ffacd0b85a97d-4f15e0a4d33mr21321002f8f.2.1798579587496; 
 Tue, 29 Dec 2026 13:26:27 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm46963133f8f.15.2026.12.29.13.26.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:27 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Subject: [PATCH v5 00/14] env: flash: Add env erase
Date: Tue, 29 Dec 2026 22:26:22 +0100
Message-Id: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAH8lNGsC/43OTWrDMBAF4KsEratg/Zuueo/QxUgzilVcu0iJa
 Ai+e+V0kVCC6WIWD2a+N1dWKCcq7HV3ZZlqKmmeWjAvOxYGmI7EE7bMZCetaMPDSMc5xhQ4TZX
 HEcrAKUMhri32SlogGyxr91+ZYvq+2Yf331zO/oPCaQXXjSGV05wvt/Iq1r3/9FTBOy565xx4F
 B7pzcNlTD7TPsyfbK2q8o4JabYw2bAelQClwGiUTzB1x6TY/Ew1zHTRdw41qqifYPoR67cw3TB
 rUBlw0ZF1f7BlWX4AtEr2q74BAAA=
X-Change-ID: 20261026-clegoffic-env-flash-erase-46d8326ae6c6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the missing erase operation to the flash environment driver.

CMD_ERASEENV comes only with an environment driver that can erase.
In the flash driver, save and erase use one common function to erase and
write the sector.
env_flash_load() no longer marks an erased copy active (it did before).

Tested on the Ironhide board and in QEMU (qemu_arm), with a single and a
redundant environment, also with an environment smaller than its sector.
The U-Boot CI passes: https://github.com/u-boot/u-boot/pull/1110

I wrote this series with the assistance of an LLM. I reviewed and tested
it, and I take responsibility for it.

checkpatch.pl warns about long lines in patch 12/14, a boot log kept as
U-Boot prints it, about #if lines, and about a split string moved from
the existing code.

---
To me, the rework from v4 to v5 makes the series easier to review: the
changes are now in small steps, and patch 11/14 mostly moves code.

To validate the factorisation in patch 11/14, I advise applying the series
and looking at that patch with "git show --color-moved".

Changes in v5:
- Reuse patches from Marek's RFC:
  https://lore.kernel.org/u-boot/20261222195238.99502-1-marek.vasut+renesas@mailbox.org/
    RFC 1 -> v5 1/14: same change, coding style fixed for checkpatch.pl
    RFC 2 -> v5 2/14: as is
    RFC 3 and 4 -> v5 3/14: merged, same code with the local variables
              renamed to addr and end, the names used in the later patches
    RFC 6 -> v5 6 and 8/14: same new order, in smaller steps
    RFC 8 -> v5 9/14: same debug print fix
    RFC 5, 7, 9, 11 and 12 -> not taken, v5 3, 4, 7, 9, 10 and 11/14
              make similar changes
    RFC 10 -> not taken, the swap of the two copies is only a few lines
              since v5 4/14
- Where each v4 patch is now:
    v4 1/8 -> v5 13/14: same change
    v4 2/8 -> v5 9/14: env_ptr is only defined without a redundant
              environment
    v4 3/8 -> dropped, the erase patch no longer needs it
    v4 4/8 -> v5 5, 6, 8, 10 and 11/14: split, as Marek asked
    v4 5/8 -> v5 14/14: one env_flash_erase() with a redundant
              environment, and one without
    v4 6/8 -> v5 7/14: env_flash_set_flag() returns an error
    v4 7/8 -> v5 3 and 4/14: split, without and with a redundant
              environment
    v4 8/8 -> v5 12/14: same change
- When saving with a redundant environment, mark the old copy obsolete
  after the rest of the new sector is written, not before (v5 8/14)
- Return the error code of the flash functions, not -EIO
- Drop the Reviewed-by trailers where the code changed
- Link to v4: https://patch.msgid.link/20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com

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
Clément Le Goffic (12):
      env: flash: Use local sector addresses without a redundant environment
      env: flash: Drop end_addr and end_addr_new
      env: flash: Return an error when saving fails
      env: flash: Prepare the data before unprotecting the flash
      env: flash: Factor out the flag update of env_flash_load()
      env: flash: Mark the old copy obsolete with env_flash_set_flag()
      env: flash: Define env_ptr only without a redundant environment
      env: flash: Use the same code in both env_flash_save() variants
      env: flash: Factor out the sector erase and write
      env: flash: Only mark a valid copy active in env_flash_load()
      env: Kconfig: Only offer CMD_ERASEENV with an env driver that can erase
      env: flash: Add an erase operation

Marek Vasut (2):
      env: flash: Split env_flash_load() between redundant and plain parts
      env: flash: Merge CONFIG_ENV_ADDR_REDUND parts

 cmd/Kconfig |   1 +
 env/Kconfig |  13 +++
 env/flash.c | 354 ++++++++++++++++++++++++++++--------------------------------
 3 files changed, 177 insertions(+), 191 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261026-clegoffic-env-flash-erase-46d8326ae6c6

Best regards,
--  
Clément Le Goffic <clegoffic@baylibre.com>

