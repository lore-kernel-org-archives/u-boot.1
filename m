Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35818606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SF7l8pbc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7B4381EB7;
	Sat, 12 Dec 2026 07:02:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m8GADTmq6sqM; Sat, 12 Dec 2026 07:02:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C79F81EBB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058953;
	b=DjxNk4yvrSobhjy0kD3YYtVhbA7spO8p8mGDV+xKpxvuT0gE8v9K1Aj7rUPQw7alDyJG
	 j7qmZUmty4b5P/XAe9qU++Af4cts54LInAcwWMuwZoXAQhNIAL/BkTBM1fmOEgRzMkxP4
	 U8Um05de6TcnbPmtiBL+VjPeYB7+xezSrR+nN+tdlK6ZO/MHgAIcO9wqdULaZPj8zFIeX
	 Bkxavd41Wyym5GVcRkn8bNVGjMsQ0Dvu3Evw3ftD+KlCMqp4y4egU1YSbbhjXVrTXqdN6
	 MzbjrIHEZyURHFR+HI1stP+3DMWsEJZy3p/SVhA8GRsn9rC1Rygi1QKaixzEA+4uXrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authenticated-Id:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TxDVQxPwtHjVgI0r2tM/sN6fswvw2v9rmAYdIiKQ1eM=;
	b=bizWVh2fGaNW29fANWPJ8xdvqDAwviulHVKnI7ullHXmKAVQdI5pNwivRrXgHpKwvHEF
	 6DxPpmO2JSAGf6epERAcJ/7dgdwVMM3MFSnWQSu+L79Ra20Y0UsBNLRTeqHW0XFK2oDsH
	 x3RcICdrhDeQAprICG/fhgG4WGTdZpOOv3nO4iEiCiV4ZNz04XOyhbHr8y6FlNpcBTka+
	 R6iFHAm88DGkp+f6nAx4qG1/+w6MTKGJq6bXMsInO3Bn0qO4Nrdc99lHQHIMVM0cSVI5l
	 2NFhw1za2lzEP/fr6QkKE2v1Vnx7XZfRIcGOAxn4Gyi11EVt6REjW1AlHlOKs6Fi9fQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058953;
	bh=TxDVQxPwtHjVgI0r2tM/sN6fswvw2v9rmAYdIiKQ1eM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SF7l8pbcXSKpogh6BgHV3/iHs8nIQwbxbh2UlYfCp5pjBqibD/b1DSuPA+fQOZJwl
	 R8BEFVNuIZ2kFNNZGGLOUfkJvWVl+hPPPtCdq1uHwmf2GSFlmEJJ5qHtcQ3o1z0/jY
	 vz2XYzVdXKMW6gvuWQkhkW6X+HQG/CMgu9YNeoj+Ymi23/jHWgOktXqP4UAgtHlM/v
	 CDAPG3n+df1rsGXXvRJP7EFmsoicnKhcl2Ae1Z2KNy9rNxWyOFwFwHdytIlvx+D8WA
	 Fqht/IZmAnMLHOMB93xEhRVu3DpGvzY+/ONvvPYDqpZg9W4vVOqPdMhRspjuBsmJCf
	 atI8su6I5eDQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C79F81EBB;
	Sat, 12 Dec 2026 07:02:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 27D601BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0CFBD60A6F
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GBLn-Z_ODWyN for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 17:59:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90D9060821
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=213.239.133.36
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.239.133.36;
 helo=mail-e681.seohost-mail.eu; envelope-from=piotr@kubik.pl;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kubik.pl
Received: from mail-e681.seohost-mail.eu (mail-e681.seohost-mail.eu
 [213.239.133.36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90D9060821
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:03 +0000 (UTC)
Received: from static-46-238-236-132.awacom.net ([46.238.236.132]
 helo=localhost)
 by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.99.5) (envelope-from <piotr@kubik.pl>)
 id 1xc4YP-00000005PMB-3gE8; Fri, 11 Dec 2026 18:37:09 +0100
From: Piotr Kubik <piotr@kubik.pl>
Subject: [PATCH 0/2] cmd: pstore: decompress compressed dump records
Date: Fri, 11 Dec 2026 18:36:46 +0100
Message-Id: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAK40HGsC/yXMQQqDMBBG4avIrBtoYpHYq5Quov7RKaKSiSIE7
 96oy2/xXiJBYAi9i0QBGwvPU4Z+FNQObuqhuMsm8zSVNlqrReIcoDr40UUob+uysuZla+cpR0u
 A5/0afr63ZW1+aON5oeP4AzMddPJyAAAA
X-Change-ID: 20261211-pstore-deflate-f893682489af
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>, 
 Aristo Chen <aristo.chen@canonical.com>
X-Mailer: b4 0.16.0
X-Authenticated-Id: piotr@kubik.pl
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux compresses the dmesg dump in ramoops by default when
CONFIG_PSTORE_COMPRESS is set, so after a panic pstore display only
says "Compressed buffer, display not available". This series lets
U-Boot inflate the record when GZIP is enabled, so the panic log can be
read easily from U-Boot when the kernel no longer boots.

Patch 1 fixes the gunzip()/zunzip() comments in gzip.h, which describe
*lenp wrongly.
Patch 2 does the decompression.

I tested it on sandbox with the new test, and on qemu-x86_64 with a
real record:

- U-Boot qemu-x86_64_defconfig plus CMD_PSTORE, GZIP, CMD_QFW and
  FAT_WRITE
- Linux 7.4-rc3 x86_64_defconfig plus PSTORE_RAM, PSTORE_COMPRESS
- kernel command line:
  memmap=0x100000$0x30000000 ramoops.mem_address=0x30000000
  ramoops.mem_size=0x100000 ramoops.record_size=0x4000
  ramoops.console_size=0x4000 ramoops.ftrace_size=0x4000 panic=3
  root=/dev/nonexistent

The kernel panics at the root mount and resets, RAM is kept, and then:

  => pstore set 0x30000000 0x100000 0x4000 0x4000 0x4000 0
  => pstore display dump

prints the dump starting with "Panic#1 Part1". pstore save writes
dmesg-ramoops-0, which matched an inflate of the raw record on the host

---
Piotr Kubik (2):
      gzip: fix the description of lenp and the return value
      cmd: pstore: decompress compressed dump records

 cmd/pstore.c                 | 137 +++++++++++++++++++++++++++++++++++++++----
 doc/usage/cmd/pstore.rst     |   9 +++
 include/gzip.h               |  13 ++--
 test/py/tests/test_pstore.py |  62 ++++++++++++++++++++
 4 files changed, 205 insertions(+), 16 deletions(-)
---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261211-pstore-deflate-f893682489af

Best regards,
--  
Piotr Kubik <piotr@kubik.pl>

