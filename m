Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157F9606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Yulu33Gq;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=nJFw/7eW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0F556060E;
	Mon, 21 Dec 2026 02:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wT7PZ4yygzUR; Mon, 21 Dec 2026 02:54:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB41560688
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821674;
	b=lL96aQqfmyFU+CLj78zFb66FRGf8NfhjwqAhh1CuXP/c+rAHZwdCiihjRysTEg0HCxBn
	 suQKBLA5fHVlTOgoop9F3h4SCdQGhgcxHRg1U9TCpwF5bQNIPKpKEB3ROH22peIUAkeoM
	 BEPaFPt5NSwz1ijgmt0aXhNEBSXIhROCiXDjHQKseXQ1R9MM1+aHlpiCLBAbXsy2F/VXf
	 7vYZ83hY/q7I4LDnhFbhChXgMinev+t40HY43cEOk/N/UFlgcsmwoFNqoD42bjnR3r2ok
	 gI5EeQvDJJgnYNACnLTjcJ87FEhkSE/RfGTI+MSmGdJiP6eAwX4FGbuk5Ql0zGgVzxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1s9RNUMz9JizKWwEUszX8Bj1UXYwihMohpM0hv5P1c4=;
	b=GCMQ0oGNdTOXCWB+8J752qcOEK6ncnLRVec5f+p83vlpsv2x8fMW0Hv58QLK7E3EivRb
	 ddxkUL99IN8B5mYtKRqa0ppCpiSLlFUO7Hohj1gOQpNqF9P26rK+RBBHMHwJTwaGpHQkw
	 rIaJD43CiCIoWAT7OCATJ+YfZ5JFOV8mS6NCm1gLY0lHRzVZLT1lnVxylZwuhO9vZeH56
	 z7PABPqyYW+BCyc+aktxaEa5k0dnOu4vQ6/KBVC/+MuR2ZrJAHXw+RKrJNY/rX7Z61CUv
	 bm0YmxXTlYYZi/Pj9mG9IQuwi067usgkG3uMXEW83CaIwR9RszqjKvLE5C6YTWrXYDQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b="nJFw/7eW";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821674;
	bh=1s9RNUMz9JizKWwEUszX8Bj1UXYwihMohpM0hv5P1c4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yulu33GqXTLcr9TakFT4cdnGvPQgMB6EIAm9UqaOwxuNMyAuxmE14g2zZtAOtE3X/
	 7ylyEUPYc3PvuKSEQPL9HfvKA8TY3lMFVCiKkMsJjscx10V28xfpxGMbEQtmAmZkc1
	 QBtUW1yFUb/XYMAiKX/HDeZrqsMbYOoVrHiKlnw6sPbyCZSpCDFeHoWdnd1ms/+6V7
	 o9WQGG1TgwM4e9O4J5shCuwsjJrnxsNFfoyUpyn2K6FDi05YEV1bkPTnndXbO3+8oO
	 jQU7oQyIUp9TTMV1AVFcXkBuh6mfV+MingemhFJ0OlUvV3VMfAjeYPKDTPTD6umXZ0
	 ZVfA8p9HPJVyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB41560688;
	Mon, 21 Dec 2026 02:54:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D1E9F3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7DD2560622
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n6-zbtQJ_ekK for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDAB8605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=nJFw/7eW
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BDAB8605EB
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:42 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E9FCF3F650
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797821020;
 bh=1s9RNUMz9JizKWwEUszX8Bj1UXYwihMohpM0hv5P1c4=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=nJFw/7eWm5MS6nFCMy8BUcgbpsLV56May5Ocfxy8xyhGr0m20xjDvZHJuG5PMxUnS
 jDW+7VhIDJoxlMc9mYqLPi11og1osL/fjlDsvPiFG9iCRtNi5QfqWoloEtKVdzIxe3
 A1OwzXWGg3H8y5Vgs1zZ5+qkZ0AhAPj/XsYeX2NnFnG8YI7MvO2rBVs/j1+uAsap/I
 JtNPncEEovEJfMICbb/ikxS1l/71QlwmPR+28hzdI9stDJEXpB2cx4It572Og2tTLf
 JwhIe59BdqAyt9H6lZdDxF5Un1CPlHDx7ALZvo9a403WVj9rI6qmOH/g62b+DrALND
 GwR24RUuPGG/vAcF2AbhKlR/oWfIfZ1mXwD8Wq4bxlDVaVvj3LwLLVeF4KFlPWwGeo
 L98XO5wYTrNEJr4ea7KTJu6qlCatHJwIelOXU0b6E5hqm4tOxm8N0kAnkqIgH9MJ+T
 xJBYhiSwXhQ9tblJFM4K4oVmmJ4mb6K0PDZy+piEpl6vyVELsURO2TAxH/MhYlcYr+
 rICymV4yxhfeI3NRo/Q80BysGaYKvnGpD6NJ71HaUrxidlyyqu41CmnsnOxD5zSAjI
 tDQTsNbTUKdWqwF8maSE/nSJfZ9TyGd0W0FbfXO7/2ZUgr0GZ2Ory1GchxQEt3rhFH
 3wNtHzhl6gBxB3TW5AHP/2sw=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b41aa2b9a8so2690429a91.3
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:43:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797821019; x=1798425819;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1s9RNUMz9JizKWwEUszX8Bj1UXYwihMohpM0hv5P1c4=;
 b=dZnEWDshc3rglAbKEoRj2R81S+aIh8qfGBDu/Z+FzRJWICiGfrZy+qT82WGZ3EJO8G
 lMme1p99Z+Vaml5RYnajBP3MmGZqvXjpXYxpxtxnRmprhdGiQ663FHhEkpGyUwkNJmBT
 bEfylnQzUgolmj3g5lpLttwc+ohZ7/Ho7gSNy2ZAcQnhqgoEqiyGM6aLpGQcSxq0ZU4x
 pWy4l7mqcUlUVfiyxL98oNUFKxNx7MtaPEs+m7Lot39aCFhYScTDWYVy16qQ105CCVek
 R8cZiMZwVkLDxuPaci91JGC0kMhcDBkhldXhDvn/0TzyTPIr/LHgN22kvmA+jbGaAkjB
 hILw==
X-Gm-Message-State: AB4q+uHW+padUaoPDP1uaWJuyMLD7o/uKcna2lLylwAsXYlSJcx5aytj
 6bbdAirfb3dSz9UfdT25SfPD8oVdKqFuMzNr3lhKAQLnqdZdXFS5ba939ZL7/01kjX1atpSN/2Y
 AdSqAo5j5g0ZZ8Ozf+B4f1JTrkJLSzqL04/ZgbmiCQcDKIHsvwUE2ojHpWvOCbdhzcfjw84FXGi
 XT5G1ei7HoT1/T9Z306g==
X-Gm-Gg: AZFdTZcLBKeio00xIsMk9TPjSGxTS5lp/o+Y6Tn65iRh+8TzTm9R/b/0Z6QYEOW3Ddt
 tLeTgQbrr2rt+TX3zEsG5pgqJ+FCF3p1MhjTY/hvbHI1dWpFfxRcIWYASufiJ/ZxCWFiyIVWdg9
 J2TPqo0oP9KjiGsPCUQYS23tzB+TW676tpIf8aCs87SEDtwVgbQyCMm9GvVPEPLZj6+rzr2cfjD
 Mkc83blgWA/OWF5oiuLsTQlwWX4rdKE/SyEB7wySSOuaOwG1M83T/wbTPh7kb0pu9j4QQEPVHy8
 ZE+9cyUuCIJKaI3gvt7ygrGUQX3A3/GYEXoA5DEER639ZteIKxKJ9RniHWwWVAMn4BQog5cmOcb
 tLj+/S3yArA6bmk7SzPxMLrEr0PClhAeH/x0nUxmG/YUVAMwtrc+G1BSZ3b9hFvO4SaqC9BVmLG
 dUGYGQ1FVwr0RmroZowZ8hs4v2DrX/cg0Id4u9GzLF2rMvL5gDVh4WxSSPIYS5bjHcGtiBlbw=
X-Received: by 2002:a17:90b:3b4b:b0:3b0:e2a9:3466 with SMTP id
 98e67ed59e1d1-3b9b3f24f72mr4190443a91.16.1797821018912; 
 Sun, 20 Dec 2026 18:43:38 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b0:e2a9:3466 with SMTP id
 98e67ed59e1d1-3b9b3f24f72mr4190435a91.16.1797821018418; 
 Sun, 20 Dec 2026 18:43:38 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-065b-a9e2-1ed2-5839.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:65b:a9e2:1ed2:5839])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9edd7ac03sm3594912a91.1.2026.12.20.18.43.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 18:43:37 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 0/4] cmd: pstore: handle the dump records as Linux does
Date: Mon, 21 Dec 2026 02:39:31 +0000
Message-ID: <20261221024043.75144-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128074801.11306-1-aristo.chen@canonical.com>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 02:54:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dump records hold the panic and oops messages of Linux, which
compresses them by default. pstore display does not show a compressed
record, and pstore save writes it as it is, to a file whose name ends
with .enc.z. This series decompresses these records in both commands,
after a fix for the names that pstore save gives to the dump records.
Each change is followed by tests in test_pstore.py that fail without it.

Patch 1 names the saved dump records after their zone, as Linux does
and as pstore display dump <n> counts them. pstore save numbered the
records that it saved instead, so a record got another name than in
/sys/fs/pstore when a zone before it held no record, for example after
the file of that zone was deleted there. Patch 2 saves two records with
an empty one between them.

Patch 3 decompresses the dump records with zunzip(), into a buffer of 3
times the zone size. This covers the records of Linux 6.6 and later,
which only compresses them with deflate, and the ones that Linux 4.17
to 6.5 compress with their default algorithm. The buffer is large
enough for the text of these records since Linux 4.20. The commit
message has the case in which an older kernel needs more, and the
kernels and algorithms that are not covered. Data in another format can
inflate without an error, so the result is only taken if it starts with
the line that Linux starts each dump with, such as "Panic#1 Part1". A
record that cannot be decompressed is handled as before, which is the
case of all of them when CONFIG_GZIP is disabled.

Patch 4 checks, with both commands, a small compressed record followed
by one that is not compressed. With pstore save it checks records whose
text is larger than their zone: one as Linux 6.6 and later write them,
one as Linux 4.17 to 6.5 do, and one that reaches the size limit once
decompressed. It also checks the records that must be kept compressed:
one that exceeds the limit by one byte, one that is cut short, one with
the zlib header of Linux 4.16 and older, one that does not hold deflate
data, the ones that inflate to something else than the text of a dump,
and one that there is no memory to decompress.

Patch 1 is a fix, and could go to main with patch 2. Patch 3 adds a
feature, so the series is for next.

Each commit builds for sandbox, sandbox64 and pinephone (arm64), and
cmd/pstore.c builds without warnings with W=1 for these and for three
32-bit boards: r8a78000_ironhide_cm33, rpi_4_32b with CMD_PSTORE
enabled (64-bit phys_size_t) and tbs2910 with CMD_PSTORE enabled
(CONFIG_GZIP disabled). The last two also link. All pstore tests pass
on sandbox.

I also ran both commands against Linux 7.2.11 on QEMU (qemu_arm64),
with dump zones larger than the record size. After an oops and a panic,
pstore display shows for each dump zone the text of the
dmesg-ramoops-<n> file that Linux has in /sys/fs/pstore, and pstore
save writes files with the same names and contents, to the host through
semihosting. This still holds after dmesg-ramoops-0 is deleted in
Linux, which leaves the record of the panic alone in dump zone 1.

Link to v1:
https://lore.kernel.org/r/20261128074801.11306-1-aristo.chen@canonical.com

Changes in v2:
- Patch 3: only take what zunzip() returns for the text of a record if
  it starts with the line that Linux starts each dump with. Data that
  is not deflate can inflate without an error, as Piotr reported in
  [1]: in sandbox, pstore save took 19 of 4000 records of random data
  and 8 of 1500 LZ4 blocks made from kernel messages for deflate ones,
  and wrote 162 bytes or less in place of each. With this check it
  takes none of them.
- Patch 4: the tests no longer print large records, which they check
  with pstore save. The test of v1 ran pstore display on 24 KiB of
  text, which sandbox also draws on its video console. In the arm64
  sandbox job of the CI, whose failure Tom reported in [2], the log
  shows it reaching the 30 s timeout of the test console. A new test,
  and a new record in the first one, cover the check of patch 3.
- Rebased on next. Patches 1 and 2 are unchanged.

[1] https://lore.kernel.org/u-boot/c36f6e51-a044-4a5c-bbfe-63d132bcf745@kubik.pl/
[2] https://lore.kernel.org/u-boot/20261217221928.GA1236623@bill-the-cat/

Aristo Chen (4):
  cmd: pstore: name the saved dump records after their zone
  test: pstore: check the names of the saved dump records
  cmd: pstore: decompress the dump records
  test: pstore: check that compressed dump records are decompressed

 cmd/pstore.c                 | 138 +++++++++++++++++++++---
 doc/usage/cmd/pstore.rst     |  13 +++
 test/py/tests/test_pstore.py | 197 ++++++++++++++++++++++++++++++++++-
 3 files changed, 335 insertions(+), 13 deletions(-)


base-commit: 7f0813d8a879f006d19b7ed9fca3c8b4a1d828b2
-- 
2.43.0

