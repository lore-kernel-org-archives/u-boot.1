Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A3D606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z1SAWvYk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8U/IUHr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 951408214E;
	Wed, 16 Dec 2026 15:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mi41D5i-fT2U; Wed, 16 Dec 2026 15:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 54E43820E9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436709;
	b=cwBqOjhrux/5hQbNC+A/fqZ7iWXirF5Bvif27obQx9fWn2hZvk+XOdG2bWdxj70ktucC
	 CTsUDnfhwYa7iP6jaJuvq+z1bqYFli7idAmDVt3QTqBt/dDQEkQrzbtGwBrFLVpW5d5Dh
	 fl+19AFffLPa7UaxvZt4kXlfMN0WGHW2GkrUzRsxpBzFtiBpQJrDEwIUkXDaij5tebRwr
	 ByC8k0AHlYJaxP7omq1GRUqVS4VPOaaJm4kXTLVb0kwlokfCI/JXMw8NWaZnbAxSxBVw/
	 60UwjnOlRY9sVPTMVzsL6o5VbiHqP8JdSQEfT2eSQCwvaL/JzdevTbDjiaXSYXCvDYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436709;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=MuEAz/y6kwQXwOJtM+GfPEoUuBPPYQfdcwdJ20VImfA=;
	b=qAseEEphEWK268rv2fLh86a/hzELu7HPj+JxBrfjftl+Xs8wzT3SLRu7WSoPMHEE2zMg
	 6IaedvHPTYQ/LVujPmRjzBC56QXmNoFcwYPgVpIwn3tftKuW9d89mqPC2WAuBjWMzLx4P
	 ZdEeQKMC128l4C8UCqsUSLwVkJTSEj3m732P/icuZaKv3R++XuZJOT4uu3v4lnLDBVzEp
	 nhS5wi2ZGiTB2NgiEZZ+03Jvsj7umiIGV1/jCvyJvUCV+kkWZcl1/572yl0HF6P1+2Xri
	 8PFSvTDQnX8pI+0VV4P+b5EYAm+KeSEG+UKVZCeq/B2RRqNXxU3Dqtm0b4f1Xjx7DIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436709;
	bh=MuEAz/y6kwQXwOJtM+GfPEoUuBPPYQfdcwdJ20VImfA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=Z1SAWvYk2oJZNBn4xLmEzJCb21NU6BzZAZb8wEb6rmOQhgCsNUdMt+M9BO8eluitU
	 p4HFMMlQNl56SAsPbs1AJbSd3L40Hej4XX9yhCCuj2o01KyrvFxszNzW7Da/RWG/7Y
	 8f/42BFRJCMiR6HGlwhUzXauGnRUqvqVj6lxHKhkUKhEp2vzHTYVZngumGddO9T4oL
	 pX+kLrTCd1b3yXqKOyZnxl3EdTsoGCcnXNK0A3W+UdlZfjSs6vZmEvWsJEss3mLuXd
	 NMtyVI3r4PnwdwhBuBqur26x7T0RCHXr9+aG1wBPN7W8pB+JYB49LNiDJKpi1Fza0V
	 HvRrRNy8rrOog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54E43820E9;
	Wed, 16 Dec 2026 15:58:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 528001A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 38BEF41006
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ayl0m4dexPyt for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6BA3240FCD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=T8U/IUHr
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6BA3240FCD
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1FDC4444BA;
 Wed, 16 Dec 2026 15:53:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 62FF51F00936;
 Wed, 16 Dec 2026 15:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436381;
 bh=MuEAz/y6kwQXwOJtM+GfPEoUuBPPYQfdcwdJ20VImfA=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=T8U/IUHrrlZbwVl1MpDV0L471aFRILhYqzo92JsacowWt0+HO19XSfJSfjlXdpGOe
 fmJiFQkfRbNOych9aqIWE9VpOZqT4iRaZolcmjs6WubjOfT8wUZS9nGWPtOQeLVEeU
 0b7rrptU05PyuRwWWZLogLYFGV32IcMjRHZn/p1YMUqOJaS0XM+bgMN2v21olGCpEx
 Mwk3g0IFCkAPF2vCEq6vaKD/oRiIio3kg3EYZfTLR2YmHThVZZMD2514B7SARyNZWi
 tRF6p29zliBI4930vAiI/ZkPxJWkSm7PikfvXdpqYl27fD/IRsPfhd5KuxmhuYgO6L
 fxZuL4KxiBjgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B414A54798;
 Wed, 16 Dec 2026 15:52:59 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] mach-snapdragon: Fix PIE text_offset underflow and
 PMIC button bind labels
Date: Wed, 16 Dec 2026 16:52:58 +0100
Message-Id: <20261216-qcom-pie-button-fixes-v2-0-3bbe9669c42e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANqzImsC/4WNQQ6CMBBFr0Jm7Zi2WIiuvIdhQcsIY4RiW4iGc
 HcLHsDly3///wUCeaYAl2wBTzMHdkMCdcjAdvXQEnKTGJRQhVSiwJd1PY5MaKYY3YB3flNAKU6
 5LK3Uha4hdUdPe5Cqt+rHYTIPsnEb24yOQ3T+sx/PcvP+fcwSBRqRG6F1k5dndW37mp/HJEO1r
 usXGhSXu8wAAAA=
X-Change-ID: 20261206-qcom-pie-button-fixes-104317c1565a
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436379; l=1424;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=H3VIRT+dXlTC6MWKRqxs+fwmj8ffUiMYgGD1lvfn+o8=;
 b=xKxsBl3LlMcGoKsB3oKE1OvemVd+GqjouN3E17p2IrIFg/HweyFz7gPRokySYhyHdF7XjRL++
 TFtQCbprrmUBQ9nce3/cPJfgT3Er1rHfacL6a2vNS3j0AYUhXFd6hK4
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailman-Approved-At: Wed, 16 Dec 2026 15:58:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix two small issues for Qualcomm Snapdragon boards using qcom_defconfig,
tested on Qualcomm SM8750 (OnePlus Pad 3): default
LNX_KRNL_IMG_TEXT_OFFSET_BASE to TEXT_BASE when POSITION_INDEPENDENT is
enabled so the ARM64 Image header emits text_offset=0x0 instead of
underflowing to 0xffffffff80000000, and move linux,code label resolution
into button_qcom_pmic_bind() so button_get_by_label() matches before
probe.

AI assistance was used during the initial audit and patch prep; all
changes and tests were reviewed and verified manually.

Changes in v2:
- Patch 1: use the "mach-snapdragon:" subject prefix (Sumit Garg).
- Patch 2: drop the redundant uc_plat->label updates from
  qcom_pwrkey_probe() (Sumit Garg).
- Rebased onto u-boot/next.
- Link to v1: https://patch.msgid.link/20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Lorenzo Golluscio (2):
      mach-snapdragon: fix PIE LNX_KRNL_IMG_TEXT_OFFSET_BASE default
      button: qcom-pmic: resolve linux,code labels during bind

 arch/arm/mach-snapdragon/Kconfig  |  1 +
 drivers/button/button-qcom-pmic.c | 13 +++++++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)
---
base-commit: 6851b31c76c8ba6ff148f59bf53ce1642ef95987
change-id: 20261206-qcom-pie-button-fixes-104317c1565a

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


