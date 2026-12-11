Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3576F606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L8Sug5pc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb7cPeHW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0819660672;
	Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iVQ6oVL_T0PA; Fri, 11 Dec 2026 02:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 043EA6063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796955265;
	b=VO0udgJtoTgL9k2LnIv5NqApdPYGdMbbTSHkIf3/fq0x+ywlrH5QKHp0ZVOHG5MnlcRQ
	 1ZTs0WcvO1cuZ4yFgx3YLOVysM+uwO+yBczjj+cq/Wn8dooi1X4keKxNe26Z+vKBcRTB1
	 +v/Mf29rGDcfmizqWmASUwKkH9rkFXz92N3JWB+3ZiEq8zFz37IWJYr2vGIdKj2UEMFNa
	 v84DyjrBHectrpyWacFr9X0sDacm3r0YCt6WVl/XD0JkuhCY/mVIKy4UKb2dzkjvKLquj
	 r8NqOXp5a33FBsoDc7PntvoqRJtvnYYhjE30XcfndRo7Lo/2IgCNU3D2zanGGItfwUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796955265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:Errors-To;
	bh=rGNdc28FoCXP+SGCI+Cd41FlIE3Mr3l2H428WG5vcA0=;
	b=BjqqkxOCa0vkM/msBzsrjjEs6tB7BVNt0546yeVrsLJwHF7sPwlODU2it8vfZMQwbWdJ
	 cyHFMLKE/OPZgx9q8WfgBWp6G+C7I5hMhmnM7egmAYFWQ4imIkRoHw3jvcxd/wJO7uh8/
	 tXZdcoA4zP7yrGuk0yIg6waqdOo/aqZCvwQ+16giFwyq8x3rJRP8L7rjJlklVwS/Y9krt
	 CXhKg+TOzNCadYzfzU3SOLd15WkYcfMTaTuqKGEbNQmpOF7qXWZ8ECHYe4iGU7YqoxWl3
	 j1a2V/67fgZEWyF9EWEwJJw//5NC0rUg6uej9lehuds6HbKi3rqWWD6KgTLHwo8umww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb7cPeHW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796955265;
	bh=rGNdc28FoCXP+SGCI+Cd41FlIE3Mr3l2H428WG5vcA0=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=L8Sug5pcmg2bRqL/1WwSNiUE6VGSn2yUvqcLi/bEI3WCvYeNPYocCVhCKCUxui5Dd
	 4vYIfGLxsofth6DCmybgR2TnOePOG2eGOxGPhQfBhp4z+QJdikW9QifCZuNaFAWegO
	 QO10y4LilqGIpLQZsYU+O45+NMM6fGttcX7bhaEulITOua3Ol9EjDlsm4QL3y1+n0n
	 BV4Hri/WK4VO3yWQz+2AruQrtiZfp/nmDA29lx5Za8RqACGQr59eO7tFiWj+7hBizJ
	 HArvfTjWW/nsM4BICpRU5vKMbuiy5AI4Z/fcw8whhpWhplJpnS8oKRUHq0mHQByXal
	 cpCIIxnaoVxcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 043EA6063E;
	Fri, 11 Dec 2026 02:14:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CD71E426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B4213605E9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ewz3JBpoxlc5 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 02:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5EAC96063E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Cb7cPeHW
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5EAC96063E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6570C61103;
 Fri, 11 Dec 2026 02:14:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 82CB31F0092B;
 Fri, 11 Dec 2026 02:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955260;
 bh=rGNdc28FoCXP+SGCI+Cd41FlIE3Mr3l2H428WG5vcA0=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Cb7cPeHWIDntQANJep9nf0YAbujXi1P6nZWZU6mJsbNgpWCAPwGTtepk1yqMCLrIc
 ivP7crO7ICrQgzn9lS3nn1MHifw+sEldaehxu161UzgvCsWHRVTCGh1ElqOBC8ROVy
 NtDk9CWQWzzL2fEQvUh+H/lBMfvN4cCjkfrCipRydW8RT0yINqSSWCj+i+UKxlby9U
 BXUBY5M+Np7k/Qzj05B5+cRdSqf3CttMwEP5PAan74X7cYSon22o4Rg9XSfVgU/4JV
 DqxUMdG7c80c99euaZAKMzOV0t5UVRHYLqGQqWSe84maYYeZp3se81hMGNjOk1w6Pw
 GdId33jDa0WGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 15F365243C;
 Fri, 11 Dec 2026 02:14:19 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/6] cmd: lwip: wget: decompress gzip and zstd while
 downloading
Date: Fri, 11 Dec 2026 02:14:13 +0000
Message-Id: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHVcG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3SQT3fL01BLd0ryCxORsINci0cg0zcDYNMVACaipoCg1LbMCbGB
 0bG0tAN184IxgAAAA
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Adriano Cordova <adrianox@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3513; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=I3nNPk6pYW78Cpy7aZTye4RjdPVxu+dEiQQmpk3eKMM=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnSMWUnWTyr1+yK4Z+v+FZDKvqN0Hbf4gDu1+wtQSsNk
 9/ZrTXuKGVhEONikBVTZJlwSONWxpKrf/09zB/AzGFlAhnCwMUpABP5eoOR4cTR8BMVqUeE5f3n
 tG7vTraxfxDw+9Jvwx21Ctwhi9Z+2cbIsPHDbc6++c4nP/1M3qzyzqp/d+C28MBvV1aK9+SunRm
 4lBcA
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NUMERIC_HTTP_ADDR,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wget -o, now in next, writes a download to a block device as it arrives.
This series adds -d gz|zstd, which decompresses on the way, onto a
block device or into memory (-d none keeps the data as is), and
zstdwrite, the zstd counterpart of gzwrite. A compressed disk image can
then go from the server to the disk without staging the whole image in
RAM.

Patch 1 widens wget_info->file_size to u64. Patch 2 lets the stream sink
write to memory, with the output reserved in LMB as for any download.
Patches 3 and 4 add gzip and zstd decoding to the sink, behind
STREAM_SINK_GZIP and STREAM_SINK_ZSTD, both off by default. Patches 5
and 6 add wget -d and zstdwrite.

Tested on a Helios4 (Armada 388, 32-bit, 2 GiB RAM, 1 GbE, SATA HDD)
with a 600 MiB disk image; the size in brackets is that of the file
downloaded, times in seconds, CRC32 of the result as expected in every
case:

                               wget -d    wget -d -o    wget to RAM,
                               to RAM     to disk       then write
  none (600 MiB)                 7.5        18.8          29.7
  gzip -6 (175.6 MiB)           10.6        22.4          25.8
  zstd -3 (156.7 MiB)           15.3        27.2          27.6
  zstd -3 --long=29 (139.7 MiB) 14.6        26.5          26.8

For gzip, the middle column is

  wget -d gz -o scsi 0 -s 40000000 http://192.168.1.6/ub-test/w29.img.gz

and the last one the sum of

  wget 0x10000000 http://192.168.1.6/ub-test/w29.img.gz
  gzwrite scsi 0 0x10000000 ${filesize} 100000 40000000

with zstdwrite in place of gzwrite for zstd, and for none

  wget 0x10000000 http://192.168.1.6/ub-test/w29.img
  scsi write 0x10000000 0x200000 0x12c000

Also on the Helios4: wget -d gz and -d zstd twice to one address and
onto a partition at an offset, CRC32 as expected; output into U-Boot's
own memory refused.

Each commit builds for sandbox, sandbox64_lwip and qemu_arm (32-bit,
lwIP); ut lib lib_test_sink_{blk,mem,gzip,zstd} and ut cmd
cmd_test_zstdwrite pass.

The unit tests do not cover a zstd window from LMB, nor wget -d itself:
the HTTP responder of sandbox's lwIP tests (test/dm/lwip_ipv6.c) returns
a fixed 9-byte body, so it cannot serve a compressed file. The board
tests above cover both.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
Igor Velkov (6):
      net: lwip: wget: keep the download size in 64 bits
      lib: stream_sink: write to memory
      lib: stream_sink: decompress gzip
      lib: stream_sink: decompress zstd
      cmd: lwip: wget: decompress while downloading
      cmd: add zstdwrite

 cmd/Kconfig                 |  16 +-
 cmd/Makefile                |   1 +
 cmd/lwip/wget.c             |  89 +++++++--
 cmd/zstdwrite.c             | 115 ++++++++++++
 configs/sandbox_defconfig   |   3 +-
 doc/usage/cmd/wget.rst      |  44 ++++-
 doc/usage/cmd/zstdwrite.rst |  77 ++++++++
 include/net-common.h        |   2 +-
 include/stream_sink.h       |  63 ++++++-
 lib/Kconfig                 |  25 ++-
 lib/stream_sink.c           | 443 +++++++++++++++++++++++++++++++++++++++++++-
 net/lwip/wget.c             |   2 +-
 test/cmd/Makefile           |   1 +
 test/cmd/zstdwrite.c        | 104 +++++++++++
 test/lib/stream_sink.c      | 341 +++++++++++++++++++++++++++++++++-
 15 files changed, 1284 insertions(+), 42 deletions(-)
---
base-commit: 1ee9117fd7025b47e53dbed378e7d583bc5710e8
change-id: 20261211-b4-wget-unpack-b48a25f035d0

Best regards,
-- 
Igor Velkov <iav@iav.lv>


