Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED4A606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m5TKUALQ;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ar3HLlF1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48D3360674;
	Mon, 21 Dec 2026 02:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5GC51zMTqof0; Mon, 21 Dec 2026 02:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6C96606BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821680;
	b=bw4faa8qMJ5EMrteAMa9O8gb9uRWOaQrNXpEBCa65dzbM0vAgZOCInxOeeBBNOBCk7zg
	 PGbExce2lEroNpIUFOKCYKHqfYB/VcRc7m4SQAxY1asvLU+0kJWXD/Cu2oBRFCyKlSdUX
	 aRJkie/WYsgF8CtdBmid/XiM71i/nUadZS+ilklsnuA4yQvc11a4e32LrD7xpKS5NuBQj
	 G6H5E7XjxtXRxYlw5MHtURdGBQmoKB0XhMHtnkagHp6pFgk0zkHeV8llDc0GVFJtmts99
	 jk215eeh1d/YL1W9RNoGsff4T/wyaeuSUQm/XCD4Y4g6WyLIc5Tc7Pvb4LcOcLnVaRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T3hai92+4U5DBMJowXMm0C3TMXZGU0KIP9MLd0mWT+0=;
	b=VvRbxVmwGBBApaNhLLf8r9jXa6L6NkHtxin6PUaznEkRM7CmQmqCuz+kSYPG0lKUlY4Y
	 c/gabYkDzDgmhigN5F3QnuCqsRxQ5u8tQOWhW0OD7ToQmfXl3mZQnqazvtv46FN2StDHt
	 +uOHoGpKXnOjdaPx3R+LCgV18a6h4yp+CDnumBkT+A9PIUeDYjc6lx8re2dvHUyWW0e+d
	 1xfrDQfCFKn049vnRwoTqp437DUp0z05v9g4oTJytg3mNXvG+vLsEWhoy6AyPpPeUn8oh
	 lCED+a34zAeYG7uPSallGhBy8yLC/848pgaX7oZ2jwhn3MbVd6nheIoiXCGT2tx0cbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ar3HLlF1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821680;
	bh=T3hai92+4U5DBMJowXMm0C3TMXZGU0KIP9MLd0mWT+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m5TKUALQMxPjjE30Z0CzMyb06CbXDgNF2w+ODe9+l1pnC9eKf6BYK2ywTsxFvgbI8
	 aW4i/4GosuINtx7DajlMssgre6SOpjrBd8N7N2LFzJSIRdhmmOcZLiCgJfOdYo4NgA
	 dlG8Gk3xFCEYzZB7AosWWo+Fuz6AbVZk1W8fNqwM+YpgWO0mH5Kl9ZfHq+5rkBqAXM
	 jza347YMv59xiAi5GQizBDnAdbZfa/v1rT0PoMnl1DWB1YDUTf7XLfZFGZJDFLQrXd
	 By17DGSYhyKdM1j35+BZGi+d6DD+ZsSzw+sHMfnOWqFqzPCqpqezDtAVbnlqS75cxy
	 e/PZ0d82dgz8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C6C96606BB;
	Mon, 21 Dec 2026 02:54:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B6E17105
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9CC7B605EB
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ShGQCQKi0ZL8 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:43:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2ECD260623
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=ar3HLlF1
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2ECD260623
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:50 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7649C3F5F1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797821028;
 bh=T3hai92+4U5DBMJowXMm0C3TMXZGU0KIP9MLd0mWT+0=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=ar3HLlF1sFgruCSyGOoZlNr/RyP9Yv6pxOcHIzCp06vqHYs0XL5uPjgr9AKVEE+rq
 0130iXK2ezXFslTbha7vBV57d0sAS4kwl16tchJanIL7io1P1GMXmNqvl6baXNF8aw
 9KBmyFv86WovhKUt1ndjwn5+/1C9YqHkZLQ5QQIsKP1QVGMiaZbG7FPcD66q2jBMZz
 X7uB5UoV3XGkgYceWrYgwHUs1GWn+56WsVh6OpB1pJ9yhszRvjat7VnFGpcEQqoa7x
 KqypeSzG5HbjBLtC8OOaoC07qNg/DdRsWMUBxSqmT2Nd8kbeRQOiTBBEHFDs3B/j9Q
 A8CefHYWT30qEN1a2NAoYwDiPq+9e2OUt3QqHWCuAXJOVoib4S+8rOB6I1CicQbyCs
 PgbPlZ5mD5fnD57BboSlQqD1FxO23DMy1pgqQSbSvRZe6e5C38wt6foco4ynjjssWu
 EJDLtQInTOXdHQ8X6eJ6qeXmhxAaJtKO732cijbP2uM4DWRjv6zJWEyYDP27lgMTGR
 pYed+Go0RjqNBkP+YqnuYS4Nojoe0bCoXCR5zPzicsQRcY232nW897VkEG1lQZD1s8
 ZjrgXNt/+GrVY4Hb5KE0Ud/6CLRny06G2Zk8gxiKj4pqag0iEZEqvy8jwza7ZmkD78
 lDXECOkuW+K7JITaKvEp9TH4=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b4092b645aso3335877a91.2
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:43:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797821027; x=1798425827;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T3hai92+4U5DBMJowXMm0C3TMXZGU0KIP9MLd0mWT+0=;
 b=X+xivbGLZXecWS4FDkUeouX4WHLANyI627MA3KpNdHM5m6Q+l+9rCO0jnwaRTjiDBh
 sj873NHLfN7KlXtcBMZA3mmqajgxke0iuFktFLVnoRuviD9y5fZFh7BCSwIb9omlzJW1
 MDL4828+R87vom7EnQUW00COgA7rY+oWgO+eA9PlI9ZLbt9PZkfkhOZNS74jNwuUPIlB
 OtO0vmwQ1aL6vpxYac2+p7hzc+32tl02Pm3eO47afpmaK6AeM2UeJiOZ7i8l0iD4EBPx
 PLbK20PSVGF0Pd66dFVlZSY+ac+AFyQli3pIY/dugWFvZDv3JtHwVXWWkhu7POyPS4RD
 5seg==
X-Gm-Message-State: AB4q+uHiQeDvyl8BIrkAylJk78yw3pZNyYzWFcfzU0jF5tcOaUoy2XVF
 BUneCBFgj5oGKVoJoSv0kxzzilo58iJWYsXefJP1ylsFIIm5Am1AnWSxer6+/zJ6/rogyHL3cEv
 ZSQUCxPEkRRfx6KOhF3M+1DGYipVVpLkH5MYSXXybDr9OFKnT7PLvKuhSuVlNTl7F1MPN9zRDUw
 Ibpp3SsuDMNcRFHWLD8g==
X-Gm-Gg: AZFdTZeifrmxa3aP8ipiqKgzT7MgThiwYxQbjmStr8ctSD6AGyQfCUSDfLFlwoPKPW0
 cgZRPDczcX/thAXwd0ewDWrYyTF9l2nkwcPPZyzTci02PTIX4PfLmRQ3Yd0iamUB2A3JJRjuApv
 UGbzeMcaYzHLcqS7jPqErv2CctOWMr692sLKVGWauShC3ZbcMvXOrGgs2CG+wly6BdPAjwIUYZf
 aiqK2UrbjIpO6GsDPtl9QuD8bVlNW+gFUx/wYc7kjczx0LQSNAzc3usgfqw+znjv5mYlb9+1QfB
 /0qQUDrSiX9Mzv83j60h15ddQ9wVWxu6XafNF3EmLlhW+WQJY/86xKg+yajiKCugl/nY9fYKEMU
 Hgeu6Svk+eb4yGG+6q46a2sVbPmGwGLRuRw0ZKExjUnscjO9HUKjyjWdkymbdCM+c/H9KcJVRUL
 Vw9IHlF7E/STXLyWjf+DaZiHUCBF4vGdoO6Ve4hg3NpItrHS7qYgn+wff7Sy+6FOmGM3m6IvM=
X-Received: by 2002:a17:90b:48c6:b0:3b9:a4d7:aad8 with SMTP id
 98e67ed59e1d1-3b9b6a8ce5cmr4394075a91.64.1797821026853; 
 Sun, 20 Dec 2026 18:43:46 -0800 (PST)
X-Received: by 2002:a17:90b:48c6:b0:3b9:a4d7:aad8 with SMTP id
 98e67ed59e1d1-3b9b6a8ce5cmr4394065a91.64.1797821026375; 
 Sun, 20 Dec 2026 18:43:46 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-065b-a9e2-1ed2-5839.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:65b:a9e2:1ed2:5839])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9edd7ac03sm3594912a91.1.2026.12.20.18.43.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 18:43:45 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 4/4] test: pstore: check that compressed dump records are
 decompressed
Date: Mon, 21 Dec 2026 02:39:35 +0000
Message-ID: <20261221024043.75144-5-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221024043.75144-1-aristo.chen@canonical.com>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261221024043.75144-1-aristo.chen@canonical.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test with a compressed dump record that pstore display and pstore
save must decompress, followed by a record that is not compressed. The
test also has records that must be kept compressed: one that is cut
short, one with the zlib header of Linux 4.16 and older, one that does
not hold deflate data, and one that inflates to a text that does not
start as a dump of Linux does.

Add a test for the line that such a text starts with. pstore save must
decompress a record with another reason and numbers of two digits, and
one that only holds this line. It must keep compressed nine records
that inflate to no text, or to a text whose first line is malformed in
one place.

Add a test with records whose text is larger than their zone: one as
Linux 6.6 and later write them and one as Linux 4.17 to 6.5 do, from a
text that the two do not compress to the same data, one that takes 3
times the size of its zone once decompressed, which is the limit, and
one that would take one byte more and must be kept compressed. pstore
save must decompress the first three. pstore display is only run on the
last one, because sandbox also draws what it prints on its video
console: in the arm64 sandbox job of the CI, pstore display was still
printing the 24 KiB of the first three when the test console gave up
after 30 seconds.

Add a test with a dump zone that the malloc pool has room for, but not
3 more times: its record must be kept compressed too.

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
v2:
- Do not print large records: check pstore display on small records
  and on the record that is above the limit, which is not printed, and
  check the records whose text is larger than their zone with pstore
  save. In the arm64 sandbox job of the CI, the test of v1 was still
  printing its 24 KiB, which sandbox also draws on its video console,
  when the test console gave up after 30 s (Tom)
- Split the test in two, with helpers that write the records and
  check the saved files
- End the record that is above the limit with a newline, so that the
  test console finds the prompt if pstore display ever shows it
- Start the texts as Linux starts a dump, add a record that inflates
  to another text to the first test, and add a test of that line
  that only uses pstore save

 test/py/tests/test_pstore.py | 171 +++++++++++++++++++++++++++++++++++
 1 file changed, 171 insertions(+)

diff --git a/test/py/tests/test_pstore.py b/test/py/tests/test_pstore.py
index 3fb262253ef..afb97486696 100644
--- a/test/py/tests/test_pstore.py
+++ b/test/py/tests/test_pstore.py
@@ -8,6 +8,7 @@ import os
 import tempfile
 import shutil
 import struct
+import zlib
 
 PSTORE_ADDR=0x3000000
 PSTORE_LENGTH=0x100000
@@ -58,6 +59,47 @@ def write_record(ubman, addr, sig, data):
         f.flush()
         ubman.run_command('host load hostfs - 0x%x %s' % (addr, f.name))
 
+def deflate(data, wbits=-zlib.MAX_WBITS):
+    """Compress data as Linux does for a dump record
+
+    A negative wbits gives deflate data without the zlib header and checksum,
+    which is what Linux 4.17 and later write.
+    """
+
+    compress = zlib.compressobj(wbits=wbits)
+    return compress.compress(data) + compress.flush()
+
+def write_dump_records(ubman, records):
+    """Write a record to each of the first dump zones
+
+    For each zone, records has the compression flag of the record, its data,
+    and what pstore save writes for it, None if the record is kept compressed.
+    """
+
+    ubman.run_command('')
+    ubman.run_command_list([
+        'mw.b 0x%x 0 0x%x' % (PSTORE_ADDR, PSTORE_LENGTH),
+        'pstore set 0x%x 0x%x' % (PSTORE_ADDR, PSTORE_LENGTH)])
+    for index, (flag, data, saved) in enumerate(records):
+        write_record(ubman, PSTORE_ADDR + index * 0x1000, PSTORE_SIG,
+                     b'====%d.0-%s\n' % (index, flag) + data)
+
+def check_saved_dump_records(ubman, records):
+    """Check the files that pstore save writes for these dump records"""
+
+    with tempfile.TemporaryDirectory() as outdir:
+        ubman.run_command('pstore save hostfs - %s' % (outdir))
+        names = []
+        for index, (flag, data, saved) in enumerate(records):
+            name = 'dmesg-ramoops-%d' % (index)
+            if saved is None:
+                # Saved as it is, under the name of a compressed record
+                name, saved = name + '.enc.z', data
+            names.append(name)
+            with open('%s/%s' % (outdir, name), 'rb') as f:
+                assert(f.read() == saved)
+        assert(sorted(os.listdir(outdir)) == sorted(names))
+
 @pytest.mark.buildconfigspec('cmd_pstore')
 def test_pstore_display_all_records(ubman):
     """Test that pstore displays all records."""
@@ -379,3 +421,132 @@ def test_pstore_save_zone_numbers(ubman):
                ['dmesg-ramoops-0', 'dmesg-ramoops-2'])
         with open('%s/dmesg-ramoops-2' % (outdir), 'rb') as f:
             assert(f.read() == b'zone 2\n')
+
+@pytest.mark.buildconfigspec('cmd_pstore')
+@pytest.mark.buildconfigspec('gzip')
+def test_pstore_compressed_dump(ubman):
+    """Test that pstore decompresses the compressed dump records."""
+
+    # The line that Linux starts a dump with, then a few lines, so that the
+    # record is shorter than its text
+    lines = b'compressed dump\n' * 8
+    text = b'Panic#1 Part1\n' + lines
+    plain = b'plain dump\n'
+    records = [
+        (b'C', deflate(text), text),
+        # Not compressed, after a record that was decompressed
+        (b'D', plain, plain),
+        # Cut short
+        (b'C', deflate(text)[:-1], None),
+        # With the zlib header of Linux 4.16 and older
+        (b'C', deflate(text, 12), None),
+        # Not deflate data
+        (b'C', b'\xff' * 32, None),
+        # Deflate data, but not the text of a dump
+        (b'C', deflate(lines), None),
+    ]
+    assert(len(records[0][1]) < len(text))
+    write_dump_records(ubman, records)
+
+    response = ubman.run_command('pstore display dump')
+    assert(response.count('**** Dump') == 2)
+    assert('Panic#1 Part1' in response)
+    assert(response.count('compressed dump') == 8)
+    assert('plain dump' in response)
+    assert(response.count('display not available') == 4)
+
+    check_saved_dump_records(ubman, records)
+
+@pytest.mark.buildconfigspec('cmd_pstore')
+@pytest.mark.buildconfigspec('gzip')
+def test_pstore_compressed_dump_header(ubman):
+    """Test that pstore only decompresses a record to the text of a dump."""
+
+    records = [(b'C', deflate(text), text) for text in (
+        # Another reason, and numbers of more than one digit
+        b'Emergency#12 Part10\ncompressed dump\n',
+        # Nothing after the line
+        b'Oops#2 Part1\n',
+    )] + [(b'C', deflate(text), None) for text in (
+        # No text, no reason, a digit in the reason, no '#', no number of the
+        # dump, no ' Part', no number of the part, no end of line after it, no
+        # end of line at all
+        b'',
+        b'#1 Part1\n',
+        b'Panic9#1 Part1\n',
+        b'Panic 1 Part1\n',
+        b'Panic# Part1\n',
+        b'Panic#1 Port1\n',
+        b'Panic#1 Part\n',
+        b'Panic#1 Part1 \n',
+        b'Panic#1 Part1',
+    )]
+    write_dump_records(ubman, records)
+
+    # pstore display is checked on such a record in the test above
+    check_saved_dump_records(ubman, records)
+
+@pytest.mark.buildconfigspec('cmd_pstore')
+@pytest.mark.buildconfigspec('gzip')
+def test_pstore_compressed_dump_large(ubman):
+    """Test that pstore decompresses dump records larger than their zone."""
+
+    # Lines that have nothing in common, twice. The second half is found 3 KiB
+    # back, which is within the window of Linux 6.6 and later, and not within
+    # the 2 KiB one of Linux 4.17 to 6.5.
+    half = b''.join(b'%08x\n' % (i * 0x9e3779b1 % 2**32) for i in range(334))
+    text = b'Oops#1 Part1\n' + half * 2
+    # As much as pstore decompresses, 3 times the size of a dump zone, which
+    # is more than Linux writes to a zone
+    limit = (b'Panic#2 Part1\n' + b'compressed dump\n' * 768)[:3 * 0x1000]
+    records = [
+        # As Linux 6.6 and later compress, then as Linux 4.17 to 6.5 do
+        (b'C', deflate(text), text),
+        (b'C', deflate(text, -11), text),
+        # At the limit once decompressed, then one byte above it
+        (b'C', deflate(limit), limit),
+        (b'C', deflate(limit + b'\n'), None),
+    ]
+    # The two windows do not give the same data
+    assert(len(records[0][1]) < len(records[1][1]))
+    write_dump_records(ubman, records)
+
+    # pstore display is only run on the record that is kept compressed:
+    # sandbox takes long to draw the 24 KiB of the other three on its video
+    # console
+    response = ubman.run_command('pstore display dump 3')
+    assert('****' not in response)
+    assert('display not available' in response)
+
+    check_saved_dump_records(ubman, records)
+
+@pytest.mark.buildconfigspec('cmd_pstore')
+@pytest.mark.buildconfigspec('gzip')
+def test_pstore_compressed_dump_no_memory(ubman):
+    """Test that pstore keeps a dump record compressed when memory is short."""
+
+    # One dump zone that the malloc pool has room for once, to read a record,
+    # but not 3 more times, to decompress it
+    malloc_len = int(ubman.config.buildconfig['config_sys_malloc_len'], 0)
+    zone = (malloc_len * 5 // 12) & ~1
+    record = 1 << (zone.bit_length() - 1)
+    data = deflate(b'Panic#1 Part1\ncompressed dump\n')
+
+    ubman.run_command('')
+    try:
+        ubman.run_command('pstore set 0x%x 0x%x 0x%x 0 0 0' %
+                          (PSTORE_ADDR, zone, record))
+        write_record(ubman, PSTORE_ADDR, PSTORE_SIG, b'====1.0-C\n' + data)
+
+        response = ubman.run_command('pstore display')
+        assert('bytes to decompress a record' in response)
+        assert('display not available' in response)
+
+        with tempfile.TemporaryDirectory() as outdir:
+            response = ubman.run_command('pstore save hostfs - %s' % (outdir))
+            assert('bytes to decompress a record' in response)
+            with open('%s/dmesg-ramoops-0.enc.z' % (outdir), 'rb') as f:
+                assert(f.read() == data)
+    finally:
+        # Restore the default record sizes
+        ubman.restart_uboot()
-- 
2.43.0

