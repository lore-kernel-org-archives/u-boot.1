Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132B2606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dj68IbSL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gk7xqzxb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF09460BAD;
	Wed, 23 Dec 2026 23:48:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MjmMUSvaDuGL; Wed, 23 Dec 2026 23:48:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DFDB460BD5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069717;
	b=i6A4/Cqac2KcleAIhgV+FBBoAXEpgMyv9Jm7CJi0QqY7QmQKfQFgtxfOODxxeb7szatm
	 oSrqkTbLgYNGK+92321KY1OZSz2T1f+CewXS8iKzR3ovSMo/wNh5hyD+njwd4pXitJXzW
	 n6CU/fc2iT7x2rYykRDluoW3PaQ1wFDy89qlMsFLE2KkcH3MZC0aQh5t2nKMzok8IOSsu
	 lYUzimbFvIqpV4l6MfWe6uDXtX2LxmRruwTnHD5BiCBSy3j/t+Acy6bnjC/NXeKqBsmlF
	 jJeJXb37DvqeeS1z0ProF+V/JXtElZr1wxgSQ64epyTsdJLZ+91XZY9qO0mYgOVdT3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069717;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=rsYCnKRonEiTAA2dletGzjSNsQN+TNcIvUIZ6361L9w=;
	b=k06WHKRBg9xfAo2XEhYhe+ubhsOXcatMQ73+la0CdAEUjc+BaELAWxAoEKOqv8oX7y92
	 zUcl+Fqggzjd6TWLnKPtOUwiPFFGb5NncI1dfisJJwGvxutK6UPoywNyxfHgCa2Rt+h50
	 T8NVitVVdnmxU01OIFWLtzZyfq2vvGi7nmOvS7iuW3lqRaO1ekgcdeHwldmmED/nIViCW
	 MGSUEYoHoIlYOkufst/znZ/a1UhX81Mo20S4QXRyvLx4zPqAmYbZ0vrI3LynmDHg9/Nqs
	 S/tSH1GLTNP4O1DPjsw+TJ+gTVp0FJuP3sqeJ5ZkLtbSy13tecHBEc5+Anq+XJJObiA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069717;
	bh=rsYCnKRonEiTAA2dletGzjSNsQN+TNcIvUIZ6361L9w=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=dj68IbSLZnPG/8/Ic0lcpJNUeifSiy2yHUkbg7bgnC2OaAA6aiLCGj11NsBfWRLN9
	 7dfNg43Yc0LCy8C5hvvZhGeanOS3PI+Qfjc5eKpZ9iWPJfIsCh8wurPE+BmtYIypW4
	 91PYZIRmgQ0nA5uQkFf4iTh4NnXsDFmgMhdmyz6S9KAR9tg/fC4aP+N19GmqpPZaad
	 kNaWqgrlZyYQitm1wYfPmrXpKCrxUfrM2DywGiGIX5ZYgEhCIli4FC7vDsk6XVZVne
	 JyeOf5RriUVvAZF4VdchHaf1i8CIUO8flxawes56qGd+TYqvoGLB+2vF/b97H1QBXN
	 sWfSIeNnuZvBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DFDB460BD5;
	Wed, 23 Dec 2026 23:48:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AED263C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A0A464008F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ii5Zq2cxF7-G for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8FC4E400FF
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=gk7xqzxb
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8FC4E400FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E09F36011A;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 10A601F000DA;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069700;
 bh=rsYCnKRonEiTAA2dletGzjSNsQN+TNcIvUIZ6361L9w=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=gk7xqzxb7Mb8cpQ0tCivSjIY9Bz4MyPcsl/ENA1mf6vxpx1oWx7Dkpnv1kinhnVkJ
 U1uxHm07RX41tfiu24H6LBDyv/n5ydObPrd9Rmblc+ABWrU1V+69B3a1spSB1H8KIt
 er+rGHp8c//m/1JnbupnMbzLH+K4HNV7sNHzUYhvbwpm9kLyY4B+HKGjhu1f1sc4Es
 tmD1Q+QAAnWohLcfp0sFxmvzJ6nm1eexFIh2d2BXFUHg0BgeVdGCElqsZ7fXlqaKgm
 nCpnmrIT7FG5qHgH2JGsgYbz/9JXMwuAGwo/9ZgPW5DUh3URCDJQ6eXIzyme2PG0mE
 UU+nowZpYtAcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 91CD057211;
 Wed, 23 Dec 2026 23:48:19 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/8] scsi: fix access above 2^32 blocks
Date: Wed, 23 Dec 2026 23:48:04 +0000
Message-Id: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgOaSkWvIg61ppqlSiMiSO9uc
 XzD/y8oJ2GFsXoh8S0qRyxo6wr87uLGKGsxUEO2JTKoXgXdctyMdMmCzvQudL4JdrBQqjNxkOc
 /TnPOH27qadhhAAAA
X-Change-ID: 20261223-scsi-above-2tib-a37af4c0f696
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2061; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=brgYXOnYm7T7v6Pif5WLVFANrONoJB05sNre7oSJxUc=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sft4Pk5l/dsetYFfza5AdkaHxX3hS3q7u4vU+fyEk
 q8ftXnaUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACaysIaRYVrrxIqyd4x38o7d
 4o7887BaJrjgVpPl9TUpTDxPF0lwxzD8d18zY9eK6sd27mdWLdb20uW8wFAdEfY06ZFI6fIVAZV
 3OQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scsi_write(), and scsi_read() without CONFIG_SYS_64BIT_LBA, truncate the
block number to 32 bits. A request above 2^32 blocks (2 TiB with 512-byte
sectors) hits a wrong block and is reported as OK. On a 6 TB SATA disk
"scsi write" to sector 0x100200000 overwrites sector 0x200000.

Patches 1-3 fix READ(16) and READ CAPACITY(16) and add WRITE(16) to the
AHCI emulation, patch 4 uses them. Patches 5 and 6 fix the same truncation
in UNMAP and in the protective MBR. Patches 7 and 8 add a sandbox test.

Tested in QEMU with a 3 TiB AHCI disk on arm and arm64 and with a 17 TiB
UFS disk on arm64. Patches 1-4 are also tested on ODROID-HC4 with a 6 TB
SATA disk, on top of [1].

"gpt write" to an AHCI disk of any size needs patch 3 of [1] too. Without
it the disk is reported one sector too large, and the backup header is
written past the end.

[1] https://lore.kernel.org/r/20261127-rk3588-sata-fixes-v2027-01-v2-0-dbdf7770972a@pardini.net

---
Igor Velkov (8):
      scsi: fix the READ(16) command
      scsi: fix READ CAPACITY(16)
      ata: ahci: support WRITE(16)
      scsi: use READ(16) and WRITE(16) above 2^32 blocks
      scsi: pass a 64-bit block number to UNMAP
      disk: efi: fix the protective MBR above 2^32 blocks
      scsi: sandbox: support writes and 16-byte commands
      test: dm: scsi: access a disk with more than 2^32 blocks

 arch/sandbox/dts/test.dts   |  7 ++++
 disk/part_efi.c             |  3 +-
 drivers/ata/ahci.c          | 38 ++++++++++-----------
 drivers/scsi/sandbox_scsi.c | 18 ++++++++--
 drivers/scsi/scsi.c         | 81 +++++++++++++++++----------------------------
 drivers/scsi/scsi_emul.c    | 35 +++++++++++++++++---
 include/scsi.h              |  3 +-
 include/scsi_emul.h         |  2 +-
 test/dm/scsi.c              | 69 ++++++++++++++++++++++++++++++++++++++
 9 files changed, 177 insertions(+), 79 deletions(-)
---
base-commit: 84728e79de21fa84e80edb8c3242d63919c136c1
change-id: 20261223-scsi-above-2tib-a37af4c0f696

Best regards,
-- 
Igor Velkov <iav@iav.lv>


