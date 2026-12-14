Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE0B606A337
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kM0bOMDj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZR3r2Tr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2559560A73;
	Tue, 15 Dec 2026 00:45:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lg8hCaCJjhrh; Tue, 15 Dec 2026 00:45:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4077B608F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295519;
	b=Nko0mbbIdyt3OPo6f3QLwNrdP4x10WE/gNnqXcXXz6+TiEHXxYZYQA85hVbfPpq8RLIc
	 h9qCgeXxRZmLbebT4tpPPls3GDBLKLmmr0M3ia5oQ8dnqN9JZ0B1SmiN6SraD+g4PrBrv
	 LT+siNg9d+cJXtb1tvBq3i6txfoCOcqBDu6GOtmmGALkPYcb14m/YlkHm/MFb+vHt9Ahs
	 y3MaqwjHVWOdGYp6z7WfRRr9qm/n8IgavCVS3T7WeGtN6brlEeQuJEcTVUjcct4OFOFaP
	 EwhkLLTfb0KvQEDrcpMS+vUBjhKdPg+8bcnZ+vZBT9pV/Q5u5bN+soG1Vb0K7Tho+bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295519;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=rJZL+VZuCiSJasAwXV5nIfTxL1QKw7fNinKqc+0mXJY=;
	b=h2uU+xea4mnOgKmy1ZvLJmACNEYfL8DfW1f4z1mL5mls76kF1fI0Jt2iG0SxD9itmIN0
	 p6Py9Xq78agfRQkAdrp0dndbUBF4SG6LfjlUEiXOfBd7/J4VTKHRf96wO/PqkaRl3lTzR
	 BH6rFDPg8+nOE1H3XSNMSoHJhDbITy2SNl8vmqtS6H1CBh9qnDJ+/o18aCDCLgUT6hcdy
	 o5NDOO914YMdUPjWa/hmH/CTXvNVo0F3BpftfAz4dw9DRxNdglG4SeGKDBiyYsBDj6gGX
	 ZPrKQpXxMTw5Htl+k5ovsSSI3nlTegVwkTeyLC64RsqR1eCG37ToJyOtdfRgoOJz7wQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295519;
	bh=rJZL+VZuCiSJasAwXV5nIfTxL1QKw7fNinKqc+0mXJY=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=kM0bOMDjNX56YV0Qn4aaYGTP2dSIKm+kfgUocb5tqMM4dyD2Xr+bXsqsZvl501unw
	 b4cCD717QpvJfmV7DOlXArCh9r796NVyttOxuXqOb2s7BeDi9vn2K1Kymu1pGbXSxM
	 FxAufLpXuhUIH+wFsJ/Y0VUSFOPI+v6SEZArCv6Kqsmt/TiekIBbzvS1r5dmwr/5D8
	 UsE8CqLF4RICqYp1uZWGANY+Ibcdgz0eWPcWhH9cDsuvK/MlOvtUh1iPzk5b+JKlNH
	 p7wQpse+yfAhw2lu7HIvhJa6EL1HHPXEABV32sduiz098TbkJRhqVqP30+g4bj7LpI
	 vL4ROEVuAAZkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4077B608F2;
	Tue, 15 Dec 2026 00:45:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 844431BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 69CE840560
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nW8Pq3haw7ff for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:32:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73F284055F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fZR3r2Tr
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 73F284055F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5DB8C42A33;
 Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AF5921F01564;
 Mon, 14 Dec 2026 23:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797291128;
 bh=rJZL+VZuCiSJasAwXV5nIfTxL1QKw7fNinKqc+0mXJY=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=fZR3r2Trt4tHVkFZ6EpUrGhbiZFAndqN0qkqf2c0Edb5eqtdSWP3voI/ZyTqYskME
 MI/JoP1R9eMBK0RUhZ3w8eRpG7yYRNiTN7uOo21uZgdhkjzNzdwJ9eZqD+2ORvWucC
 0vfl3mrpTEI9L4HsI+nAWCgsEhGIK3L6hQeGbl49AGWcqu8kN0U9xhMccSIVenSZLd
 SG8rG2Sf6LS/YkGPMQgVYawHKQi614w95qhhUVhoFE6+Ui3nRwgtydQ0JlF6UNVfhF
 5PZrZMIcbkp8N4mZcbFyI0zf49+598qMFIDyM4m9Y2eKqRe/KRPSGb18DH/9DDNZgP
 Qzz107f7hwV/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0C17F53DC2;
 Mon, 14 Dec 2026 23:32:07 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Subject: [PATCH v2 0/2] dfu: expand env references in dfu_alt_info; export
 kernel_addr_r_size
Date: Tue, 15 Dec 2026 00:31:44 +0100
Message-Id: <20261215-b4-dfu-alt-info-env-expand-v2-0-c3dd6447f5cd@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NSw6DIBQAr2JY9zWI33TVezQuAB/1NRYMILEx3
 r1qL9DlJJOZlQX0hIHdspV5TBTI2R3EJWN6kPaJQP3OTHBR55yXoErozQxyjEDWOECbAJdJ2h7
 aumqkKApdmZbtgcmjoeWMP7ofh1m9UMejeBgDhej857yn/PD+GqUcODSco+JYlarO75N30dm3p
 PGq3Zt127Z9ATaBAMbbAAAA
X-Change-ID: 20261004-b4-dfu-alt-info-env-expand-8657a233c5f8
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Tom Rini <trini@konsulko.com>, Sean Anderson <sean.anderson@linux.dev>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Antony Kurniawan Soemardi <linux@smankusors.com>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291126; l=1864;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=pmYhf8zAg87vlWBJkFKR6xi58JZpGHieqIh2P7pz1Nc=;
 b=L5bWqL9Y1ZvF/nWWDYImfT05aP3JD8yNE2T1b5Zwg0TWmfwOVKOj5xEkcxCSjmaTjPGdm7qiT
 BIC9Y2NhilIAOdaVKxwD0xfM4k8MIQBmcLnQjuCSjiZCKfdPAcs6rgn
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
X-Mailman-Approved-At: Tue, 15 Dec 2026 00:45:17 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dfu_alt_info is read via env_get() which doesn't expand ${var}
references the way hush does on a command line so a board had to
hardcode the address and size of a buffer it wanted a DFU alt to point at.
This adds the expansion in drivers/dfu/dfu.c and exports kernel_addr_r_size
on Snapdragon next to kernel_addr_r.

The expansion goes into a 1K buffer the size boards already use for
dfu_alt_info and fails with -ENOSPC instead of truncating.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
Changes in v2:
- Use a fixed 1K buffer as the boards do for dfu_alt_info instead of
  guessing the size and check the result of the expansion
- Add KERNEL_ADDR_SIZE for kernel_addr_r_size as for KERNEL_COMP_SIZE
- Link to v1: https://patch.msgid.link/20261004-b4-dfu-alt-info-env-expand-v1-0-700eb0e54b61@protonmail.com

To: u-boot@lists.u-boot-project.org
To: Sumit Garg <sumit.garg@kernel.org>
To: u-boot-qcom@groups.io
Cc: Lukasz Majewski <lukma@nabladev.com>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Tom Rini <trini@konsulko.com>
Cc: Petr Hodina <petr.hodina@protonmail.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Casey Connolly <casey.connolly@linaro.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Michael Srba <Michael.Srba@seznam.cz>

---
Petr Hodina (2):
      dfu: expand ${...} env references in dfu_alt_info before parsing
      arm: snapdragon: export kernel_addr_r_size

 arch/arm/mach-snapdragon/board.c |  4 +++-
 drivers/dfu/dfu.c                | 17 ++++++++++++++++-
 2 files changed, 19 insertions(+), 2 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261004-b4-dfu-alt-info-env-expand-8657a233c5f8

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


