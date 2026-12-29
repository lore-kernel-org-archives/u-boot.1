Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97FE606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DMlZ6kno;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=NNwpkooX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96985606BF;
	Tue, 29 Dec 2026 14:25:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZxYY_YjSKGLA; Tue, 29 Dec 2026 14:25:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 63C64606CA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554303;
	b=VQ7xiSKGfzNbOlYX+cax3Gk/xzDWE9u24S0OvzMwK3NbUTqFFst1B5AQHuHoZ0EZLzG0
	 1ycLWGLIrL2kUhN+zPfgPJo+cQuMSOWaV9lSz97X7tiNh+amQ3BOiHo3uy0BTqYcOlOLP
	 LHRADVxGmLStk8wf4hrTIpKGF/usJfBZu+uvCmvPFsNzFD4AoXRgkfiSElKIyIcUgZwXO
	 74/9ZTqOxhdxI37+F075XbuUlwUWhAHprm6sNEKd6ZpgViNjH7PJaf2FE0kOGTG19Ocnd
	 k8IgknJCz0qOnyPqyKB7GLzQqeW76wKd7hCwMRR/uL4NzZ4s18963GH6+/RWuGO04/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554303;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6owBv2XX2LGUdYidaJdXNU06GGbM7Qy8fdJyt33G7LM=;
	b=CUNdMl49B+8XX60gYslO+mcQ4s1SrqRZ2cCux4urmYdM/bvSCpk6j2EQTSFCBUqiLbFw
	 paHgnAb3aCoYgwyx/mZSa5FyHI4i6ufPCf/Hf1X8dPa4FWFDckgLwSd0dw1VCGICPSqK2
	 /lkzQVwVGpc0GWIdQwGal92B5f1Qo1ZN8jXTXBp15r/9nXlGP/QGTogUCTyU7xpZ0UKQc
	 OWuliwh5x+J+0mX0M4B/+w39eWqiFsDUEwr/yHIZczih6/Dl/s6ojVzOtZglYlNkYvF8U
	 Ln5p0GIDP45PKt96rgA50eQIjvKIFCuio2KZG3/esBb/YMSl4gbKyySTogvuvqidx4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=NNwpkooX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554303;
	bh=6owBv2XX2LGUdYidaJdXNU06GGbM7Qy8fdJyt33G7LM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DMlZ6knoVnW4+lX3AoffNtirFVi7+8234ywfr5qeedWiqMkDi/ZxHGQZcmYDAXkOg
	 /1CsfWIxnDBsxtnGQADsT551yM+KPtleIABlgtG6PpYAENoWALOjfo5zeh9wXvpktR
	 9YrqvzMNk5jzvDdbGob3Csq7AUuRfcmhcOQ9aM2hJUV74LCU+V4p016FpNETUrszJF
	 QYpJbv3XwO2C6L6pUfJXOLnksL/0np8ffmbwrXcM+fa5sTPd6tDA1cpkdrlejze1wz
	 LYwGheJ9Bmfdr/d4DjNumToRHl6auakhR+THz2+tuBlDduyx7fFbew7Gd+bsWLmniB
	 /ldsfyPcgzl7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63C64606CA;
	Tue, 29 Dec 2026 14:25:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 38F4F43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 202946068D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tk0binpCuBU4 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 03:11:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A7ACE605CF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=NNwpkooX
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A7ACE605CF
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:13 +0000 (UTC)
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id EB9E840214
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798513872;
 bh=6owBv2XX2LGUdYidaJdXNU06GGbM7Qy8fdJyt33G7LM=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=NNwpkooXoqA28K2kd+7BxL3CImu12utIdKV3mWSSRMe855W/7fX6FsLmBuSNIBVVm
 kEvYdnf0wSWrt8irf/daqz8x/B5u5nvYX2WbuMobioew67SX3VFrHZQqY8v3lxVeC1
 GHvqbdfYjLF69vjQbjpIwyebhPomHQBCbKuXM90ZpZc2CXWy4xHQ5+c2ZnRNFH7pkx
 DPdNvXTXNPxM3NJRciUHrXQ033y0MkxoEJCzLQl+SN/UMxf3oHlPTVcyUSNyeU0lkj
 wugMC9IRnpqWUF8+H6zuCfHoyFVrjU4pDWS5ruWeLKVkIqkCH4gPCfUR+0CmH9aPAY
 m1Fe5TudUI1nPZuroqtD8e43R3rE9OpQqgwpeoZTWS22I3wcWx9w3zaWvhEDHoJ80r
 w/nSX0zS0Ad9AIA08ONvyLB39O8mp6zBFYbQNQMzb9HmBlxecu9s7vkDBONkqB20an
 38NRYjTomKdIjchY+EkHPK6EYo6fFSmi7lpcI/4b0bYCw8OMUIvnfjGNeyyVtWIdTz
 fWDxYYoGkF0hBLlpUndNkwEKOwD5atSO7Of1uQYg60C7O4EGB93xrCf0YWkWwn2PGL
 61LpsDC0RK77mqe36AHMsoPFkUstjacbR/h+Q0ClE9VzDNtqagyni0vZaMZDqJCXCU
 GFM5NWaaHe5kgjom7hpBvY5Q=
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e09abcc92aso3739622b3a.2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:11:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798513870; x=1799118670;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6owBv2XX2LGUdYidaJdXNU06GGbM7Qy8fdJyt33G7LM=;
 b=LyQb6cQ/YQWyyVR26gm7DlaW5HFYy3xDmiHliGIQTACMJddz8Z8AiAVWL0z2jfiPJF
 DBJgZrWabUPMo9wMZHD9Vb2/GGuScAdyeXUDQ6dqUU4EsX+HDY7apFJBy4ZHW7tdgujJ
 3983LLQM9vFsrR/VN6jbxJhsIH8uyR4AMSNDMI7pY3hSPvxVUoUUA/7CbByYM50AlV7b
 aHaGWLvJzJnS7aZdBk03S1WBhA6xvLrUObipC2+6r/8MEjpIoMY4KmSvRhskA7kYKrCC
 WCnEqZ5asaDGfq74fnl1UFv6AxBCOQ+cWUWZ8y4v2ztK/cVuHk+dgZMpUfls771HU9X2
 VNDA==
X-Gm-Message-State: AB4q+uHqxiHHXCaxFWPrCqhoAWyq66eC6Tr1Qk7n1vjGHONoUULVSVr/
 io7jLKqUNuH1tKPzqyctdKhSwAsZ4D6GYd2k1TFRG0Jjtb3gaZdpUIlc/M+DiBLXXOWUJOMcrEr
 uA/8r6vdJfC13GqPoLNZRrlDvl5/wuYWDZTJ0jG0GGfIl6KtgjZVvNQF20wJf2nB/1S7I48gVnc
 fhMMV9ZL/ProxSqBMQGA==
X-Gm-Gg: AZFdTZd2A70DrA4fUo4SpXhaydzNFyeYHkjRJ6Wh5yN76fc8k4CNynyrEdp6wIOrCNN
 gYTQCJ7pW8RQ8ZjBeED+tcyJ2wJC8MLhITBZnvx1hFoZa81xSjxot/XwlqhNl5dz9YxdCfptZ56
 cLjLjFAx4SFkAH9wccw+hRAMNczKEv4sGT/P9ltZYpItl+qw2tJ2dP5Cyqoe4y9Nx04qGqzWI9l
 LCpQH2aB12H0QVJ+1z2gK3xeyHifoMJiNE3R1EgVc8pfOovbDuOlZJWpUxCT9tGa6RFTlCA4VpA
 toENBIe7BdaeInyiDuO0Gmj04N01Wr2b1SBD8Minw/JMqy4xCjyPYwxUt/szZwTPIgNGxFBJzgh
 2WtAUrfKfXr3/gBwz2a8pV5cJhUs+8PlYe3XVh7Yqqg6s5YQGvmzJiucKJXV8JTQARqt6wcHlKk
 fiFo3yz8+JEgJSwztEj/MZZsdukYcSvmM3XU+n12hcGdlaxBJOglLY+3fmzPjjw42S1zV/y0HmV
 7Gu01Mpmqs06fbk+Nc=
X-Received: by 2002:a05:6a00:1789:b0:8f2:4156:3bb9 with SMTP id
 d2e1a72fcca58-8f274d70e90mr16489203b3a.25.1798513870292; 
 Mon, 28 Dec 2026 19:11:10 -0800 (PST)
X-Received: by 2002:a05:6a00:1789:b0:8f2:4156:3bb9 with SMTP id
 d2e1a72fcca58-8f274d70e90mr16489184b3a.25.1798513869814; 
 Mon, 28 Dec 2026 19:11:09 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d269-8bb1-43bc-a815-a9eb.dynamic-ip6.hinet.net.
 [2001:b011:3808:d269:8bb1:43bc:a815:a9eb])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628f8e7sm20938754b3a.48.2026.12.28.19.11.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 19:11:09 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Rasmus Villemoes <ravi@prevas.dk>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 3/4] tools: mkimage: avoid signing a FIT more than once
Date: Tue, 29 Dec 2026 03:07:50 +0000
Message-ID: <20261229030840.1382131-4-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229030840.1382131-1-aristo.chen@canonical.com>
References: <20261229030840.1382131-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To make room for hashes, signatures and public keys, fit_handle_file()
extends the FIT and the blob that receives the keys (-K, the key blob)
by an estimate: 1 KiB for each signature node, 128 bytes for each hash
node and 256 bytes for each dm-verity node. Each time the FIT or the
key blob is full, it starts again with 1 KiB more, until the space
that it adds reaches 64 KiB. Every attempt makes the signatures again
from the first one and extends the file of the key blob once more.

With an RSA-4096 key, mkimage 2027.01-rc5 and one sha256 hash node in
each image, a FIT with one image and one signed configuration is
signed twice when the key blob has no free space. One with 24 images
and 40 signed configurations which each use all 24 takes 19 attempts
and 664 signing operations for its 40 signatures, and adds 988 KiB to
the key blob. One with 12 images and 64 such configurations cannot be
signed. Its estimate of 65.5 KiB is too small, and as that is more
than 64 KiB there is no second attempt:

    mkimage Can't add hashes to FIT blob: -28

The number of signing operations matters with a signing service that
has to be told beforehand how often a key will be used:
commit 7d4eacb0e68a ("mkimage: do a rough estimate for the size needed
for hashes/signatures") added the estimate for such a service.

Give the FIT and a copy of the key blob 1 MiB of room on top of the
estimate, add everything in one attempt and then shrink both to the
size that the estimate would have given them, or to as many KiB more
as their contents need. Write the key blob to its file only when the
hashes, signatures and keys have all been added: so far a run that
failed left it extended, with the keys that were added until then.
Should the room not be enough, start again with twice as much, up to
256 MiB.

As the estimate stays as free space, a run which succeeded in one
attempt before writes the same FIT and the same key blob, byte for
byte, except with these key blobs:

- one whose file is shorter than its header says is now rejected
- one which is in version 16, or has its blocks out of order, or has
  bytes after its end is changed by fdt_open_into() in every run now.
  So far a run with an estimate of 0 that needed one attempt left such
  a blob as it was.

When mkimage needed several attempts before, the FIT is the same, or
smaller by the KiB which only the key blob needed.

In every run, two more things change:

- mkimage needs the room while it works. Under a file size limit
  (ulimit -f) which the FIT with the estimate and the room exceeds, it
  is now killed by SIGXFSZ and leaves its temporary files behind. The
  FIT and the file of the key blob, each with the estimate and the
  room added, have to stay below 2 GiB.
- the key blob is no longer changed in place: of two runs of mkimage
  that update the same key blob at the same time, the one that ends
  last drops what the other one added. Before, both changed one shared
  mapping of the file, with no lock between them.

Fixes: a9468115699d ("mkimage: Automatically make space in FDT when full")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 tools/fit_image.c | 135 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 110 insertions(+), 25 deletions(-)

diff --git a/tools/fit_image.c b/tools/fit_image.c
index 44f05cd3556..1f13bf80c1b 100644
--- a/tools/fit_image.c
+++ b/tools/fit_image.c
@@ -22,8 +22,13 @@
 #include <version.h>
 #include <u-boot/crc.h>
 
-/* Room that a FIT gets while mkimage adds to it */
+/*
+ * Room that a FIT gets while mkimage adds to it. For the hashes, signatures
+ * and keys, the FIT and the key blob get it on top of the estimate, and if
+ * that is not enough it is doubled until it is, up to the maximum.
+ */
 #define FIT_WORK_ROOM		0x100000
+#define FIT_WORK_ROOM_MAX	0x10000000
 
 static struct legacy_img_hdr header;
 
@@ -113,18 +118,54 @@ static int fit_estimate_hash_sig_size(struct image_tool_params *params, const ch
 	return estimate;
 }
 
+/**
+ * fit_shrink_blob() - Give back the room which an FDT blob did not need
+ *
+ * @blob: FDT blob which had room added for an update
+ * @size: Size that the blob is to have, if its contents fit in that
+ * Return: New size of the blob: @size, or as many kilobytes more as the
+ *	contents need
+ */
+static size_t fit_shrink_blob(void *blob, size_t size)
+{
+	/* After fdt_open_into() the strings are the last block of the blob */
+	size_t used = fdt_off_dt_strings(blob) + fdt_size_dt_strings(blob);
+
+	if (used > size)
+		size += ALIGN(used - size, 1024);
+	fdt_set_totalsize(blob, size);
+
+	return size;
+}
+
+/**
+ * fit_add_file_data() - Add hashes and signatures to a FIT, keys to a blob
+ *
+ * The FIT and the blob that receives the keys (-K, the key blob) are updated
+ * with @size_inc and @room bytes to spare. Afterwards they are @size_inc
+ * bytes larger than before, or as many kilobytes more as their contents
+ * need. The key blob is only written when all of this succeeded.
+ *
+ * @params: Image parameters
+ * @size_inc: Estimate of the space which is needed
+ * @room: Room for the update, on top of @size_inc
+ * @tmpfile: File with the FIT
+ * Return: 0 if OK, -ENOSPC if @room was not enough, other -ve value on other
+ *	error
+ */
 static int fit_add_file_data(struct image_tool_params *params, size_t size_inc,
-			     const char *tmpfile)
+			     size_t room, const char *tmpfile)
 {
-	int tfd, destfd = 0;
+	int tfd, destfd = -1;
 	void *dest_blob = NULL;
-	off_t destfd_size = 0;
+	size_t dest_size = 0;
 	struct stat sbuf;
+	size_t size = 0;
 	void *ptr;
 	int ret = 0;
 
-	tfd = mmap_fdt(params->cmdname, tmpfile, size_inc, &ptr, &sbuf, true,
-		       false);
+	tfd = mmap_fdt(params->cmdname, tmpfile, size_inc + room, &ptr, &sbuf,
+		       true, false);
 	if (tfd < 0) {
 		fprintf(stderr, "Cannot map FDT file '%s'\n", tmpfile);
 		return -EIO;
@@ -132,15 +173,33 @@ static int fit_add_file_data(struct image_tool_params *params, size_t size_inc,
 
 	if (params->keydest) {
 		struct stat dest_sbuf;
+		void *map;
 
-		destfd = mmap_fdt(params->cmdname, params->keydest, size_inc,
-				  &dest_blob, &dest_sbuf, false,
-				  false);
+		destfd = mmap_fdt(params->cmdname, params->keydest, 0, &map,
+				  &dest_sbuf, false, false);
 		if (destfd < 0) {
 			ret = -EIO;
-			goto err_keydest;
+			goto out;
+		}
+
+		/*
+		 * Add the keys to a copy which has the room for them. libfdt
+		 * only works on a blob that is smaller than INT_MAX bytes.
+		 */
+		dest_size = dest_sbuf.st_size + size_inc;
+		if ((uint64_t)dest_sbuf.st_size + size_inc + room < INT_MAX)
+			dest_blob = calloc(1, dest_size + room);
+		if (dest_blob)
+			memcpy(dest_blob, map, dest_sbuf.st_size);
+		munmap(map, dest_sbuf.st_size);
+		if (!dest_blob ||
+		    fdt_totalsize(dest_blob) > dest_sbuf.st_size ||
+		    fdt_open_into(dest_blob, dest_blob, dest_size + room)) {
+			fprintf(stderr, "%s: Cannot expand %s\n",
+				params->cmdname, params->keydest);
+			ret = -EIO;
+			goto out;
 		}
-		destfd_size = dest_sbuf.st_size;
 	}
 
 	/* for first image creation, add a timestamp at offset 0 i.e., root  */
@@ -172,14 +231,36 @@ static int fit_add_file_data(struct image_tool_params *params, size_t size_inc,
 						&params->summary);
 	}
 
-	if (dest_blob) {
-		munmap(dest_blob, destfd_size);
-		close(destfd);
-	}
-
-err_keydest:
+out:
+	if (!ret)
+		size = fit_shrink_blob(ptr, sbuf.st_size - room);
 	munmap(ptr, sbuf.st_size);
+	if (!ret && ftruncate(tfd, size)) {
+		fprintf(stderr, "%s: Can't shrink %s: %s\n",
+			params->cmdname, tmpfile, strerror(errno));
+		ret = -EIO;
+	}
 	close(tfd);
+
+	if (!ret && dest_blob) {
+		dest_size = fit_shrink_blob(dest_blob, dest_size);
+		/*
+		 * Extend the file before writing to it: if it is not allowed
+		 * to grow (file size limit), this fails before any byte of
+		 * the blob is overwritten.
+		 */
+		if (ftruncate(destfd, dest_size) ||
+		    write(destfd, dest_blob, dest_size) != (ssize_t)dest_size) {
+			fprintf(stderr, "%s: Can't write %s: %s\n",
+				params->cmdname, params->keydest,
+				strerror(errno));
+			ret = -EIO;
+		}
+	}
+	free(dest_blob);
+	if (destfd >= 0)
+		close(destfd);
+
 	return ret;
 }
 
@@ -1653,6 +1734,7 @@ static int fit_handle_file(struct image_tool_params *params)
 	char tmpfile[MKIMAGE_MAX_TMPFILE_LEN];
 	char bakfile[MKIMAGE_MAX_TMPFILE_LEN + 4] = {0};
 	char cmd[MKIMAGE_MAX_DTC_CMDLINE_LEN];
+	size_t room = FIT_WORK_ROOM;
 	int size_inc;
 	int ret = EXIT_FAILURE;
 
@@ -1717,11 +1799,14 @@ static int fit_handle_file(struct image_tool_params *params)
 	rename(tmpfile, bakfile);
 
 	/*
-	 * Set hashes for images in the blob and compute
-	 * signatures. We do an attempt at estimating the expected
-	 * extra size, but just in case that is not sufficient, keep
-	 * trying adding 1K, with a reasonable upper bound of 64K
-	 * total, until we succeed.
+	 * Set hashes for images in the blob and compute signatures. How
+	 * much space that takes is only known when it is done, as it
+	 * depends on the signatures, on the nodes they cover and on the
+	 * keys. So fit_add_file_data() works with a lot of room on top of
+	 * an estimate, so that normally every signature is made only once,
+	 * and gives back the room which was not needed. What was not needed
+	 * of the estimate stays as free space, as it did before. Should
+	 * even that room not be enough, start again with twice as much.
 	 */
 	size_inc = fit_estimate_hash_sig_size(params, bakfile);
 	if (size_inc < 0)
@@ -1732,11 +1817,11 @@ static int fit_handle_file(struct image_tool_params *params)
 			ret = -EIO;
 			break;
 		}
-		ret = fit_add_file_data(params, size_inc, tmpfile);
+		ret = fit_add_file_data(params, size_inc, room, tmpfile);
 		if (!ret || ret != -ENOSPC)
 			break;
-		size_inc += 1024;
-	} while (size_inc < 64 * 1024);
+		room *= 2;
+	} while (room <= FIT_WORK_ROOM_MAX);
 
 	if (ret) {
 		fprintf(stderr, "%s Can't add hashes to FIT blob: %d\n",
-- 
2.43.0

