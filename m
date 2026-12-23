Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2411606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xzRUc5wX;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=5KTEJ3CP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BE4480F35;
	Wed, 23 Dec 2026 11:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8PfWy_lMTz3A; Wed, 23 Dec 2026 11:53:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0419280F2B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026804;
	b=nQbfXwBlnfkKoDwZt6/jSARzs96GF1DyQUDlFV5RKSBWTIeDb0qGKSdeEAGMxvr/CEsC
	 +ciyvbRersXE27Ib/qvxn+tvzrfLVbjFDIgEWseXGEQyZ7ZjbNTlCZeyBWKN96qAjBE1L
	 P4ORG+GgF1lBerjziHnpI1OuIJikipSJJt3hB6XBwvPiSGijXZGcv8cRpFrKenjzlWFcl
	 z7iXF1lK5yMDQm2XeT6MpeWBxtcfd8bSujhdaGVqVEQHuDLZm3waSZuTAfOZZxq51DVHN
	 YsJD8U0mvczRyNSaUd+S46KCIZrNbgbYXrcNo2VXrGvsC6RtIn6e3o4gLobEbanf8sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026804;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=63w5npcOSrHMn4TNZHGGaOqo2D81B3Ac9SXdbMBjHIY=;
	b=jKNRgrILQdSepSVcWdd7T7hMWDtb812/oHwHnSPmoGQOPN5LcQQhqjCIjzmNUtVIo3QS
	 xXYhh6+Z9u0EqPKLbZBJKf6tW+J9KsibB4IPOGMW/iUuAVaj+xJWnP07FW24BremMG8Sh
	 bD43kMzibXj77uTA4bksOYXFtXNzrhBdAfs1Vay/62kDhoPTPEu2LiKhhzls3W9rr81h9
	 1qnao+QlX9dSGmZ7hM8VI5GIkCvJGCP1IsQdOjvGEbiD3BINrsoN08tMcKh3MEGrV8YUp
	 ZhYW0dHYhv+C1volNMHvZ+FZ/2Qc3pJ2gd6IBPa4mdpotwKqjK8ATtjG4iOBWsp7PFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798026804;
	bh=63w5npcOSrHMn4TNZHGGaOqo2D81B3Ac9SXdbMBjHIY=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xzRUc5wXiGbHMnlKLNuPsqxpv3cm50TrsvKZgXDsSqnzo9HVPq4ujmMHHsjECEJn1
	 /AjcSWsiNaaYPmFG/LcHDK7VxoBmykgZJzlG2V4kQlIFv6uJTwU9bpOLvum/kbwoRC
	 qn2DZ6ChvPMCohAibSNHi8cnCu+0yzjYlQrFYtiXFD9lkvqNEQOz4l2QCc7Nwsq4uf
	 Sj71SvRv7thJutIgewHaCw9u3w+RqhIWaFNiatanSL9F28rYNlVlysAIw3OZiBzH8k
	 i0CvBhqIIqagbaF0/t8qC+GKIWYab/VBL+fQ6uCbF0TsoDw0a6yvSfmiq0tKamflsU
	 bfg3VU72GjW8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0419280F2B;
	Wed, 23 Dec 2026 11:53:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D097422D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B64F6401B9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HLyL__hbbZ17 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8098340120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=5KTEJ3CP
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8098340120
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:19 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so11000885e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798026798; x=1798631598;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=63w5npcOSrHMn4TNZHGGaOqo2D81B3Ac9SXdbMBjHIY=;
 b=5KTEJ3CPh9RXo68LSrGP3AvTp2PNhOyPv5+KojNcqk49wNZI9CRLxvyG34cM+Nn52W
 674l0HtCRqxYhP6r9ABiOWBGP/YBwxO+skeLWvjQPjJuyHZwvOqjvDsk43r55o5sbjpp
 CgSVXEPye42D10oCwmjhiJihTrng+GyZupZQDqSBC6nhb8y/LJMJ4vNS7QS/s1a6pKgG
 lWpjKRaMnnYE3mFBh/vTtixXgOMzedjy2gfN4/DfQKgopRSImxZRzfAqIKr9aLNUsHUu
 2t1KQIPbLH4wqc0SuIhDv/RBhnGYo8nqLm0R3AgbpYIopZgsydQ6tzKZuC7QQHfm2FrB
 2GxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026798; x=1798631598;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=63w5npcOSrHMn4TNZHGGaOqo2D81B3Ac9SXdbMBjHIY=;
 b=OvGCom8FWBEnv3OyDtEuHeAqN/YublybIShj2hGEv95DpKKHfDsIaJaE77QrFz+Fin
 7QdDCT9+EGHig+s+rwPUztUwznY0+sAigwQR2oePmEGBMOPom0guSg4tpwB52et4oTFR
 bocYg7hlVAeX7CpGGsSlmN3Fduob1ENThK8mlXoUEAmDr9Y4mo7KsXWkwoH2TWSzQqBk
 RjPcPcAQ76+LfdQFeQRAVz7vsMbaikB03fJ04ueonQuMETOlxan4e92lYLAIFR5Hz219
 MMeOMO9f02n0JPjaFqgdPj3mq+HT5kuof45Spy3pYwqLEhDCTLu7OIz1UTnS7HjW5do7
 68BA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgXQ7+01wg6oQy52XK24H8AdSzn5X+wQDxiMPNbnGtVARGfkPhRQkFdHy/l7FiUGIHW08K0QM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF/4/E7y5pemgUcLssKHr2ZJosEPnHBsz80x4ONLbLG4Fvb+QPK
 V2tOCbtXXIMup/hctqS9Ne+LKn5VItgRxAGtDsAk7f7R4BrqnkNiNo9+JstQa0Cgihs=
X-Gm-Gg: AZFdTZfbADnHCaoLoqqcwchH0b/JWTqqSlM1tbiJvv/dFBt/hEff6nuUxagWBcOB0FS
 XCJMT9sz1Cx6WV5PwNu6C35jppBL744OqJJtyk0tXFEfJxlOZlNopKAc3FpPo0QDnN2AYQKWONd
 D4cyaBARHFCZKj4i7M3u+TrciuR2AzBN5ICLgkJthaGLyfhmeNnCZUKmJ5grHiaLCyZjMh4IWJZ
 66IF/zX+2yXhYXn2ru7QG4o51LffCSxGtOTJgjn/9EPyBnCVzmcMYg1KjM+eF9P72F/FzjqPQMG
 U4GX44xRQOO+RfiEdjFS/R2HgtbXIoaUQgrf8CX6POR1msmekYLI7yMDsyR5w+7q6DjzA6mnHs6
 Q26yayygoJ2V4q5vbWR/gfX+rVn0oKzfi0tgbbgk06CLTDrMHg1R3IVAFsdfFevts4Z+PrfRvTn
 CI9X/u18NoGDauH9x2KFPkM0x3W186XJGSrEzBsQ8l73LqIx+SUvM6uN31n0ApMjKdgszPkMAYB
 fRt18O9D7H+32M1YEcBOK5I6BYiWb0g8W5mBOew0hkgxCYcGswYIRoo2wmFvwvWghdjJBTGU+tu
 PQBK/D0OvHITy/NHmFmg7R/C4YVAIgMuH8SfhxSmseGk14dALMSH4OjXCzmHdSWO5KNEJZgUVyL
 itxlkajL7fz/Tc/l5uGEe7sTBCWe0f5CwFGCQYJF9Y3LS7aUwPw==
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id
 5b1f17b1804b1-4bdcf8bfb46mr97867355e9.14.1798026797981; 
 Wed, 23 Dec 2026 03:53:17 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae.
 [83.110.133.2]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm264279475e9.2.2026.12.23.03.53.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:53:17 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v2 0/3] nvme: Drop late completions of timed-out commands
Date: Wed, 23 Dec 2026 15:53:00 +0400
Message-Id: <20261223-nvme-fixes-v2-0-11f468f7d44c@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6CMBBEf4Xs2ZpuNQKe+A/DAWEra7Q0XWw0p
 P9uwavHl3kzs4BQYBI4FwsEiiw8uQxmV0A/du5GiofMYLQ5IeJBufgkZflNomqjB20HS6aqIRd
 8oC3I/qX9sbyud+rndWE1RpZ5Cp/tLeLq/R2OqLTqsMK+NPaoqWzsg72nsHc0Q5tS+gI3rk0bu
 AAAAA==
X-Change-ID: 20261113-nvme-fixes-920d0fdfe289
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org, 
 Wenbin Song <wenbin.song@nxp.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Prashant Kamble <prashant.kamble223@gmail.com>, Torsten Duwe <duwe@suse.de>, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2400; i=alchark@flipper.net;
 h=from:subject:message-id; bh=XGbLujnNXD0iNPL1b5ev+zrfD4czO8Vy39q6xDrEAOg=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrb1NuLF6T3R+/+73RW12tE30M/eWT2WZMv57rFLPiV
 VGhsPSbjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKZa1pWR4dS+HdJyGxOSOSr90g+um5NxO1i8QWb+8Zu+b1Tuu8pc3s7IcPjIvVM
 f3v2oKP358vpTyfzmd8veOa0/cG1N+YPGOL2dW9kB
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a command times out, nvme_submit_sync_cmd() returns without
consuming its completion queue entry, so the next command treats the
completion the controller posts once the timed-out one does finish as
its own. From then on every command gets the completion of the one
before it. On a Rock 5B with a Kingston NV-series disk, which is slow to
serve its first read, this left the disk recorded as a single DOS
partition of type 0xee.

The last patch matches each completion to its command by the command ID
and drops the completions of other commands. The controller returns the
command ID unchanged and never interprets it, so the second patch keeps
command IDs in host byte order, as Linux does, rather than converting
them to little-endian, and the comparison needs no byte swapping. The
first patch fixes a similar mismatch in the declared byte order of the
PRP list, which sparse reports; it changes no generated code.

Tested on a Rock 5B, with the I/O timeout forced down to 1us for one
read: the late completion is dropped, the next read returns the right
data, and the disk still boots through the EFI bootflow. Also tested in
QEMU with an emulated NVMe disk on ppce500 (big-endian) and arm64: the
timeout and drop warnings print the same command ID, and reads, including
ones that go through a PRP list, return the right data.

CI for this series: https://git.u-boot-project.org/u-boot/contributors/alchark/u-boot/-/pipelines/2575

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v2:
- Drop the first two patches, applied to u-boot-nvme-next
- Add "nvme: Keep command IDs in host byte order", and compare command
  IDs directly in "nvme: Drop late completions of commands that timed
  out" (Bin Meng)
- Add "nvme: Declare the PRP list as little-endian"
- Link to v1: https://patch.msgid.link/20261113-nvme-fixes-v1-0-a181c72f40e7@flipper.net

---
Alexey Charkov (3):
      nvme: Declare the PRP list as little-endian
      nvme: Keep command IDs in host byte order
      nvme: Drop late completions of commands that timed out

 drivers/nvme/nvme.c | 27 +++++++++++++++++++++------
 drivers/nvme/nvme.h |  2 +-
 2 files changed, 22 insertions(+), 7 deletions(-)
---
base-commit: 401312d45ab18790d5b97ebaa1ea754cf004a1c5
change-id: 20261113-nvme-fixes-920d0fdfe289

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

