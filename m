Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5F5606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 18:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ObOTpHWW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=jf5mx5qM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=dha45aEh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D258606D5;
	Tue, 29 Dec 2026 18:05:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JHcdiNQwnp3G; Tue, 29 Dec 2026 18:05:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3FE79606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798567527;
	b=ruVWBXYjxYF6UtyrVOh2ff4IdvswQkx/x5RIEmlpEX0GAJ6B/sAX1EMcDMiI9cVEtVKU
	 Uj3oSdwbeyVUMaSZIBiI3Vq4KamQk5S5BZ8m4qiiopMH6fXE1GWNG/g8bMCm4o2T/msKA
	 f66dZP8o4dA236BQFg7WmzTgwLtcThBOj9AOEwfjwYt2E8Kru89Gus/GLUdOacYSe77CK
	 DmyEOp2gAjLsCcPsK5p9kHWlK/xGwqN+8xyt0LVmFHvSO6rvQxVa8YSGV2XfKjJGloERO
	 86wYuhFtO/MWT9Xk8s9Xm9xOwaVSYrj9HH/ac2m+86KhY3PGBP/QkJv+vBwg0xrwmSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Received:List-Unsubscribe-Post:From:To:
	 Cc:Subject:Date:Message-id:X-Mailer:MIME-version:Content-type:
	 Content-transfer-encoding:Reporting-Meta:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CyYKw/mQWIT9fxBa9sNRs34xmxYk17LPlbRp3JFs1Mg=;
	b=mAx5e2kAPebngOhQbLSL3G3kgt8LRQsZS2x+9vnXSoROGUfd77IOaFVr+8W/KrxQK8s4
	 TDTAXL0eWQsa/Fbe50L3rslzZ+hQOmMJyhManZqCluACOo12FHvgIxg/Ozpp6Stt78SGx
	 gr9RDTkj/HS2RnRqy0XJV5f30z1HpLpMChMCo4LNQCz/tg7vvYRjq366fwA7EbiNPaHL2
	 oYugE8KhBIwgSh931/XWiP4Wr8ebJQPMwrQg/JWqfQG5Qi9TmyutA5fjEOSehjIl1whT8
	 IKPWIzmLzEJ0GDL8CFjWLHI9bAcsRVTh8PfHz8RjqX6cAlO5LlPoQDwl4VsGbAfH/bA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=alegon.dev;
	dkim=pass header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=jf5mx5qM;
	dkim=pass header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=dha45aEh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798567527;
	bh=CyYKw/mQWIT9fxBa9sNRs34xmxYk17LPlbRp3JFs1Mg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ObOTpHWWamZtp7STBVdfTSZ90wxWHoi/p1vaTkCYg0fo/LVRErmJWTAbMKHA0Yqei
	 CnrUQiHlrtOb8ZGyTyRDtx31YjzQi2xiRz4Rdsn8uIKZ9ZVeaanXtsyFjY50KlQ8I0
	 nn172OUY3ID0frGd8JL6tGnTgKEQcsYRRG6Z9iTtjIL/E8OD81n54c2OsQkwM92Qua
	 j5txqznAMucsxOX7Bi9/yLyDS/iztnnn1P9AN+NUpa1wOjfTQDDa2JdOynVZsHveZT
	 JpKqvelqQwgElg0VeifUpKkK13D9OQrEyaBG7LKNzaAJToAkfbEko6JgUwnrIDL0z8
	 GyXKLUmj4SSmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FE79606B3;
	Tue, 29 Dec 2026 18:05:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 13EE22F5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0444B606B3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sJ_YLmnG0P1q for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 18:05:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 42EE36069C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=155.248.140.126
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=155.248.140.126;
 helo=aee248adj126.mad1.oracleemaildelivery.com;
 envelope-from=bounces+u-boot=lists.u-boot-project.org@mad1.rp.oracleemaildelivery.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=alegon.dev
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev
 header.a=rsa-sha256 header.s=mail header.b=jf5mx5qM; 
 dkim=pass (2048-bit key,
 unprotected) header.d=mad1.rp.oracleemaildelivery.com
 header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256
 header.s=prod-mad-20220811 header.b=dha45aEh
Received: from aee248adj126.mad1.oracleemaildelivery.com
 (aee248adj126.mad1.oracleemaildelivery.com [155.248.140.126])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 42EE36069C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=mail; d=alegon.dev;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=CyYKw/mQWIT9fxBa9sNRs34xmxYk17LPlbRp3JFs1Mg=;
 b=jf5mx5qMsmsLoHoy6eKT6pcFcbT9cgQL2IZTowawrpfJYje9DLWFhsrCdOyd4H2CQzpUFN3zP0/f
 vC04JeYzEVOlZS2xROz19dOGVdN0Lk9dVkxVXL0CwgmCZ1iEc6TMMfax6gbQeWMZoz4Aj9P1slXX
 z8ui42UzTD6QxOdzGdOEFbbgEdmcIiwEIVwSFDbaksOglmZX+nMb+BfhAu2T29A9v75fu8WB0eHz
 fl43R07cvLkdm4NcsLNcph6aR2dBvwxHn1mPi9hmPcDtGLi6sd2j3eKt9uW7xABYX5zsCJ4Zriog
 jX8u5L8ytWZa7P8XyzkUf2xcin31nKV/SALyLA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=prod-mad-20220811;
 d=mad1.rp.oracleemaildelivery.com;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=CyYKw/mQWIT9fxBa9sNRs34xmxYk17LPlbRp3JFs1Mg=;
 b=dha45aEhuTzfFd9DxLT03cCQgqRZOiQ6Tc9O8bR869Lp8+VMLedSuCQi9xXi1iHP8itQ5/Ra3gGK
 Ye70xQFd1n5uMXdmS4JLhahKdR0Hsy4y3BlHlTwd9BVWyZHBVaYaTt6EMlQBPFknd3BYoPUYg1ZW
 +1JinJYH62JmEOXBsHSThwigiEEy///VXR/FJb/JXFDJthiv9nqiF+4J0seaYrB8LVMh6XqsvC9d
 h7AQ0Z5CBlrQc2JTiEmp/pNRDPalf2l94PWSIKhcHmQCRqfY2tzjqqAsgZSvhah6DOZDRPIQ/1UC
 4NwCzrIKai6bkwa2yvY/WRkxCZqLuVVUg4c0LQ==
Received: by omta-ad1-fd2-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com
 (Oracle Communications Messaging Server 8.1.0.1.20261204 64bit (built Dec  4
 2026)) with ESMTPS id
 <0TQT1CAKSJKXRC50@omta-ad1-fd2-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com>
 for
 u-boot@lists.u-boot-project.org; Tue, 29 Dec 2026 18:05:21 +0000 (GMT)
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,	Sughosh Ganu <sughosh.ganu@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
Subject: [PATCH 0/4] drivers: rng: add generic Jitterentropy RNG driver
Date: Tue, 29 Dec 2026 19:04:57 +0100
Message-id: <20261229180504.3182337-1-me@alegon.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-version: 1.0
Content-type: text/plain; charset=UTF-8
Content-transfer-encoding: 8bit
Reporting-Meta: AAHglszwlhcB1fdDkqKEn4dwpidp3DXAJyoBSbr2PyW1Z4w/oRXhzp7D9nSK/I55
 yCIrJhxs4vhCJi2G3ee+1YVeZgAhYjXOb5sSJRchBfDtYQdgLHA5ttpHB2E+/0Iw
 KIO40u3Zup8L6515mii55SrBFxQKkW5QBxVj2WydhYyI6McasupzKjEGwEJDSSZu
 9IIVDR4J+v8FF/Wqt55wI0EpWh9WvxA5NHXkf5r5pNtU9PmdOcIetY3HEROsvIRk
 QUpBbn8nbIjwk5GRZ9lpjdiwaF8x1D6sm/Ze6S9G3MHEVfoNDUFljj3C7y254nIZ
 dunzjn4eHFsVEIvKqIxx2DPye+4M0nvYGuyqG+GeFV/hBlrLTzq6OmsYl98GVctq
 FS7cNuhWiBMBrpwh9rkQ9HJg1nZ6J/2ek3lkUe/Py+pIIfgvbF96W+qVJro7
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some of U-Boot's current features rely on RNG devices that provide
high-quality randomness to work, such as EFI RNG protocol support, KASLR
seed initialization, and TLS support in mbedtls, which is used by the
`wget` command and in turn enables EFI HTTP boot from HTTPS URLs.

However, upstream U-Boot offers a relatively small selection of RNG
device drivers, and most of them are highly platform-specific.
Exceptions include drivers for the RISC-V Zkr extensions, the ARMv8.5
RNDR register, TPM RNG, OP-TEE, and ARM SMCCC, but all of them require
hardware or firmware support.

To enable many more platforms to be able to generate high-quality
randomness despite a lack of specific firmware or hardware interfaces
for RNG, let's add a software-only TRNG driver backed by the
[Jitterentropy library], an established piece of software that has
been [integrated into the Linux kernel] and packaged by many Linux
distributions.

Jitterentropy works by observing small differences in the execution time
of code that accesses memory as a result of microarchitectural state
differences, most notably due to interrupt service routine execution,
cache line misses, and differences in CPU and DRAM timings and
frequencies. Tests are run on these differences to assert their entropy
and repeatedly seed a SHA3-256 XDRBG, whose output can be used for
cryptographic operations. Because the generator is seeded by measures of
physical phenomena, it can be described as a TRNG.

It follows that, as many real platforms have a suitable high-resolution
timer, alongside hard-to-predict microarchitectural state variations
that affect code execution timings, Jitterentropy can perhaps be the
most widely applicable RNG driver possible for U-Boot, bringing support
for RNG-dependent features to many platforms at once. However,
Jitterentropy requires compute and memory resources that may be
significant on constrained devices, and can fail during runtime if it
cannot generate enough entropy, so more efficient RNG firmware or
hardware remains preferable.

I have tested this RNG driver to work on a Pine H64 model B board, based
on the Allwinner H6 SoC with four ARM Cortex A53 CPU cores, and whose
dedicated TRNG hardware is currently not supported by U-Boot. I am aware
that James Hillard is submitting patches to [support the Crypto Engine
of this family of SoCs], but those patches do not include TRNG support
and do not address the desirability of a general, software-only CSRNG
fallback driver.

I inspired my approach to incorporate the third-party Jitterentropy
library code by that taken on commit 13de8483388c ("mbedtls: add mbedtls
into the build system"), where mbedtls was checked-in as a Git subtree.
It was a design goal of mine to not modify any files from that subtree,
to keep traceability and upgradeability high.

[Jitterentropy library]: https://www.chronox.de/jent/
[integrated into the Linux kernel]:
https://github.com/torvalds/linux/commit/bb5530e4082446aac3a3d69780cd4dbfa4520013
[support the Crypto Engine of this family of SoCs]:
https://patchwork.ozlabs.org/project/uboot/list/?series=542766

Alejandro González (4):
  Squashed 'lib/jitterentropy/external/jitterentropy/' content from
    commit e783cf1c450
  lib: jitterentropy: add Kbuild and platform glue
  drivers: rng: add Kconfig for Jitterentropy RNG
  drivers: rng: add generic Jitterentropy RNG driver

 MAINTAINERS                                   |   5 +
 Makefile                                      |   4 +
 drivers/rng/Kconfig                           |  83 ++++++++++++
 drivers/rng/Makefile                          |   1 +
 drivers/rng/jitterentropy_rng.c               | 127 ++++++++++++++++++
 lib/Makefile                                  |   2 +
 lib/jitterentropy/Makefile                    |  17 +++
 lib/jitterentropy/README                      |  14 ++
 lib/jitterentropy/jitterentropy.h             |  14 ++
 .../port/jitterentropy-base-user.h            |  93 +++++++++++++
 10 files changed, 360 insertions(+)
 create mode 100644 drivers/rng/jitterentropy_rng.c
 create mode 100644 lib/jitterentropy/Makefile
 create mode 100644 lib/jitterentropy/README
 create mode 100644 lib/jitterentropy/jitterentropy.h
 create mode 100644 lib/jitterentropy/port/jitterentropy-base-user.h

-- 
2.55.0

