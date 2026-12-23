Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3823E606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=png+DsS9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k52I6sdd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 30624608E0;
	Wed, 23 Dec 2026 23:48:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DuQF4Xu9ACc0; Wed, 23 Dec 2026 23:48:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2B60A60B67
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069706;
	b=HC0xaHDRTemacD4RusOZPYCUwJ4KcErTSBo2ZTmahrFL3oG7LSeuvLMx6+tDa+3Z9UkM
	 TusMvCFC1gns0H3frWBOh3dCtPug7X0rnfCS50o5V0mgE86A5K7QAfdwei+JzwBM0PYEj
	 Bqrt2N+SSFIs3MPaoub+lbzTGqf+NEoL0PSRWvKD0HuTJY1g51xmGgma91XtgbwiscxMy
	 4WrNBDUjyZLZ8XJeYqA7a7FK/FkLCL69Ynkk9lomn+Gr6E2iUqLr15fL7k87Y8STsuLJ0
	 sLUlLbMBtMuDYxM6uN16SDHN59QfWc3YrRbonvDmZL9mQiGAK8adIT17Lx/v7fopTlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069706;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=rSnvnISlOn/QC2IJbjVwTeqkChPfnmKIov7/gh5oQp0=;
	b=NYmalhjtaPEBwZXZOJAc0J1koxA782+it4V4YU4LywguOaqNdNJEzkFilA9e/W3RJzYy
	 KK2Gbg+kBQv+KRK/VRVSuxkKhVGj+C4bKjoVgjC3OAS694FiP6GlM5ReFEO2JzjPDyVaH
	 5rRYet6dl0mNhwu5Kd6oo+QuZbWVr4nTOXTXPXx5QcqehYCNAWR1hE55omyzJ7UrhcvEi
	 cCpLsbrhaibueqLO03etpLPoIl4kqRFb8I/VeCJpf9TM/eHp9McLZAZKxBMGRAFqa8T/w
	 lGxKG8KaKrpZMHtEThwO9HfyexSDyhClu9C+VUNUhzcNGYkaIWIQwPMjxlPRuabVJQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069706;
	bh=rSnvnISlOn/QC2IJbjVwTeqkChPfnmKIov7/gh5oQp0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=png+DsS9TF5i5wLPbsRB3RACEqeB3vMGDrnitFqiXzuH4dFlpYItn8/lPgE8T/ccu
	 7aqoA3dWnA6a7UvjxzdqmteTWzZlYXHFcOdwBNyIwLs6DP2reLMzEY7S/JhqJEYBqL
	 g1xLb4zCgTquL1Yd22j+03y0l1KI5B7tBmKj/spvc5E9nkIYQhG9hAywqlPcEPkRyu
	 Q1qXq8wghQs2UaJEAIKijGNoq6rX5J75337KsUKNvp0Z7/03o9D80rOGaayHq4ZSae
	 TZ7cOF8QxF04OQinkb5/KiGOG+E6YHKfvOA9LT/fRDNMpFL+bwtxuOaBG1RaXH2dnV
	 IVM3/vNdL8aKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B60A60B67;
	Wed, 23 Dec 2026 23:48:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B0B2F3F9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A249540AE3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n-f0W40HwCo3 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E1E2F40B07
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=k52I6sdd
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E1E2F40B07
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6E7434092A;
 Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B10FC1F000DC;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069702;
 bh=rSnvnISlOn/QC2IJbjVwTeqkChPfnmKIov7/gh5oQp0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=k52I6sddRyhyDqhu4E6xECpR2wW7mRQCUtz74cI++2oH9xLXAVXJ5RUhGmEEx6+Oz
 WKcompaYFwfZ8XZUJS619iNh7P6rwlhNjPPZBuublMxUhhMG6vC5zgjyBc4j0tiO+8
 R6fsUdGnlsjdvguE9k8CNtIaRmP8wvM2QCbt/Q7AJCmEs3tBby8Lf9A3fU7xzInBJp
 MGhEddGHAg9klrv6WVNaFHnuXgk377Jn5dwBHg4213Gwd5vhD9bA9yRfrH1+vtcRkT
 LqWZ/tkuHpSk5IRu1/704gkZayyfzTlBLMF/9RSwDCHelX7fE7JrMtRUZ0Mohz6c3E
 XLTosI5pxPqyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4122B57224;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:10 +0000
Subject: [PATCH 6/8] disk: efi: fix the protective MBR above 2^32 blocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-6-9d4eb81deb03@iav.lv>
References: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
In-Reply-To: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
To: Tom Rini <trini@konsulko.com>, 
 Mark Langsdorf <mark.langsdorf@gmail.com>, Andre Przywara <osp@andrep.de>, 
 u-boot@lists.u-boot-project.org, Gabe Black <gabeblack@chromium.org>, 
 Hung-Te Lin <hungte@chromium.org>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Piotr Wilczek <p.wilczek@samsung.com>
Cc: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 =?utf-8?q?=C5=81ukasz_Majewski?= <l.majewski@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Denis Mukhin <dmukhin@ford.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Ricardo Pardini <ricardo@pardini.net>, Shi Liang <dolphine1209@gmail.com>, 
 Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1054; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=SzBfuFCIZaG9Nzz+/8PZBywFeceqiL/MDC1Z/xHR7So=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sQebD55+f01lVVDHtHKV1Lxtqw06xDduylP4Xe42z
 X4Sw2nDjlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjAR7z8M/1RYBC3mR+2Iq8g6
 Hfula3btDPMnUudkXxt4JykcCrE3LGH4n3w7U/a2/v71l5yOMslYTmPidCwO/8ScvF/nQ8MLo/O
 efAA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

The size in the protective MBR is truncated to 32 bits. It has to be
0xffffffff if the disk is larger than that. sfdisk reports a PMBR size
mismatch on a 6 TB disk after "gpt write".

Fixes: 40684ddb83a5 ("gpt: Support for GPT (GUID Partition Table) restoration")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 disk/part_efi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/disk/part_efi.c b/disk/part_efi.c
index d8751297fbe..7492e5faa5e 100644
--- a/disk/part_efi.c
+++ b/disk/part_efi.c
@@ -380,7 +380,8 @@ static int set_protective_mbr(struct blk_desc *desc)
 	p_mbr->signature = cpu_to_le16(MSDOS_MBR_SIGNATURE);
 	p_mbr->partition_record[0].sys_ind = EFI_PMBR_OSTYPE_EFI_GPT;
 	p_mbr->partition_record[0].start_sect = cpu_to_le32(1);
-	p_mbr->partition_record[0].nr_sects = cpu_to_le32((u32)desc->lba - 1);
+	p_mbr->partition_record[0].nr_sects =
+		cpu_to_le32(min_t(u64, desc->lba - 1, U32_MAX));
 
 	/* Write MBR sector to the MMC device */
 	if (blk_dwrite(desc, 0, 1, p_mbr) != 1) {

-- 
2.53.0


