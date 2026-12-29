Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E270606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=blJ62vhn;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=mW25SGcF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 51FAE80CF8;
	Tue, 29 Dec 2026 14:25:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R9ZpR4o_4zTF; Tue, 29 Dec 2026 14:25:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 223C280CB8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554302;
	b=kfja1BZ7j59gFXe+bYkvx0SPDuDHjMrp/X2Da+0JODoSnmWnd6nMV0Gpkn35nfIstJTN
	 Dc+/v8Tv8prNpMH5D6Xuos7DPbAM6N0XDmaxW4NSnXlj+KsVcGra1xuAyyAiQeKubkAPw
	 kXdCNrwbr4plM33h9YEdenvBVqYmfVxP+GqJ5KHhIM4xHi5ZF88lfn42c2Ile+kb5UQAa
	 k7L5bnasnJoNfo8lAf4lhf1cDWT1E1gfRavvLwCHT/VKqd12RmYXquGLK5P/xZ9He0eCY
	 KKkEwX25VgjKOHgmJWWj2drlPp/ZOtC9ZsHA3oRpl737hXRcyUToZT28lpvpXxaiEkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554302;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aaeVaf/If6joi5mqYc+97M5aKDJeLXwBD566yVNYeEw=;
	b=SYChY5nygq0MZxHJzQEj43UQozn1mbUOKN22b3f/cC85aL3JtnMYoQDincgoGh5xwK3v
	 uVTPhLNn1N1JcXYavHqRRpYht2pQexgVEpF3CeeEUrfF4czjekVwEwVywSPmscLDVmMwu
	 PuA7H3fx06o7Qte5SH2iDRlwJuIonhyhIT6NV5xWH9RUxMpfWAsu4IxH/e0SxKYiS2KhL
	 j/iRnThjuX7gO1LX/VY4b3IzIFl7EXSpB5590ZAbIg9fshfY4yIHG3SEXy3rfKRArT6Fx
	 TJyzRBGU+yxZJViKyLERqOQlD4S5k96wwfJt2SiCO2v1lHQNSKj1Ik5TmEcRyrmlMkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554302;
	bh=aaeVaf/If6joi5mqYc+97M5aKDJeLXwBD566yVNYeEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=blJ62vhnSEZM/C1o68fFokY/i7CX0wg1qmmltN4Gb3RoWt+93KyySHa/LrS9jVg8T
	 Ocut19Q2gK0xVzKX5GeDxndxtsGMYKNJybHtm/eXnhN805iVDIFac3zhcxe/m4/jaR
	 CGFvvftXVyeSoZ1GxIpHg1tWSoanttM/kQHR2qS9hYM8zPc+wgN+VgBGoIQPwnaE9U
	 4mw/3+1TGPDfdT/izBTfNatlK62z2gTqQG7g2utPgAqgeKrCm0UmR9YbNdeaDDM3TO
	 O5tG6PF/gRypvecs8VnUD5rKzKdhajmuGJKMFcVla32DxMP+x8tN/0uCk7GTeQ0HAm
	 JAROf82ZjD37A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 223C280CB8;
	Tue, 29 Dec 2026 14:25:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 077B33D9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 054164040C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KiW-hkVu_8Gm for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 03:11:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C5E72403E3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=mW25SGcF
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C5E72403E3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:11 +0000 (UTC)
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9A8D940212
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798513869;
 bh=aaeVaf/If6joi5mqYc+97M5aKDJeLXwBD566yVNYeEw=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=mW25SGcFg3fS82OblnOTveEcGupuE8OCD+W9sTM2GjkCyz2rOkn7b06lBe3Hw94zc
 77QyD9lab0NTRLaFq4fQK22oqOvqCNRZiTrAfQwVlTSNg9+ZWua0kDSrLmXwwKhxgi
 jmGZFzn6hVOdQK8gfPO/y96tKDxGcU6wPuAJwdUo522juY526aS6WWRn9AiMX5ZHNl
 9giTIQxwWu1wLKKTNNHcp1L7Zo5dVlPI0Q8ydfAnHKeRlpOTFgKyjTWI7t5a+ozRaR
 l/I9JF44UTcSYgObM1oHe4Sk+JS+A1VV0MRb27L4w7AC5JsRR0ruPmmR46jxLFROLt
 4EJSfevZLfkuDc3/x0vqiXA9Dkii83ylok5tF7DDd0G34G2ZehuC2e6kj97pgUbGxX
 be0kM+Z/hQ5j1/Xc/1JL6yK9kjfx6RoCYLFWEC+A8UYkX/uEP1+Sb0MHUKzzw839si
 y0zSCvWmsiiz5kiqXUUpUimtLT9l/Gjt6MZ5XBXfjQq6Ky1NS+ytteS7QeBhw6cR0I
 fxStsDN/qDzWlfBUQcuEXo4fcSgoHtOdH3GcABUIAdAuvCP5sj7FFCGVjj8zI2zfP4
 EH6WfgZc1lEwi1f8dT7SldLsbu+bWjUBKUDlN9t70CFHei+bufRYKGLU4yElECDlVw
 jNUKVYly6rYkQX2SQGl894kk=
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8f2304e2653so5268855b3a.3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:11:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798513868; x=1799118668;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aaeVaf/If6joi5mqYc+97M5aKDJeLXwBD566yVNYeEw=;
 b=qlaIaZXQjZil+GUstvU/ixcDU1gCtuw2BDcZX0Bn2DXdIJEBZi03NVz+tqyryMLvJW
 lJSgBf8q1eaKiopL1jyT9mHjeDkXMhxnRnt3k3wxYCqUgmPI7TegWMD5XlIOy3E/0JWA
 yoERbSTGri1QCl+R8YI3oOpdqaLdkzKIhDaoqx4MX1qOpweTIlGgV2jC5mJTH95eRf7U
 uuEB+WqDulC90kbfLdwf7r6I3/oLofXGcu2opRYam5dDXHzmH8K4tBj0XymOXm6AmxEY
 KZYEEBDbmpDHSw+M8c8NW2ndIqGUGIO1DyvnxB5igcLVG7AICIINYbFYBscv0qvIR509
 zrAQ==
X-Gm-Message-State: AB4q+uH1t9GS+mkP29FxwKwNafrxsMkla8nbINfAS8VqZMvKS02vt1KY
 ov1//rP5aK0aEEXMn8d8gCCqtbtPyvpBKhZb8MJrMSOGQ9Mdpq7cdp7IhS3ULx5M9GZeS4N2bkS
 65tUGXauVkz2mUlD96J+4TFq6E3NfILXY+1KJp0bu7oOkrfZTZj1pImmqCEAhSlheeW0YWjC+LJ
 Rexl/2hpC/ZE8/GMfAYg==
X-Gm-Gg: AZFdTZddEG0xhYMDQAa3FXLnSuflxDiayuM2BEx6aQoJOxr5pylJsnzJsJUZ5Ipw1kT
 YKv0mzH2UiS33taxAV0nLh0enhzI2G03KrlFpjPQ3y5OgdMSLMXX/z4vUxylzOX6yiimSwfPlfe
 ywL/86bwy51hJWFcRes+sYjeFi08CAo7q+P/3dyI8Jkyz8g5uW8/UHnzEOPS2xAHRsh1o3P+Ez3
 hAByfhtzZZzVWOSyq6XBGRWdKg56IFJ0mQq8BzmEiZxy8U7cR6RqHzhOdcmUzz4F425caCWOVkl
 /3RIT53WKHsl4OnqMAuk18No/au5+AJ3t5d7G9Al5DAzdX6H54UYHS9mdwUrbA6B6PA7IUlSTZT
 ElzhwRXf/xAPYmY8RgtaSb27wWnRWYVuJgKF2nnaKzaZSokejExHRo7grJUHKx8R3y1bDy3gYp3
 oj3UmmMjJCwbMKLXDvJyZ+ZZgcWftk1EB1VFrpHIctgUnGy4BzX5SFx2nibgKZu2n8LWKRRFMJA
 PzKmLmQ70LkKMAHt6Q=
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id
 d2e1a72fcca58-8f274c6bb79mr16822747b3a.15.1798513868147; 
 Mon, 28 Dec 2026 19:11:08 -0800 (PST)
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id
 d2e1a72fcca58-8f274c6bb79mr16822731b3a.15.1798513867798; 
 Mon, 28 Dec 2026 19:11:07 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d269-8bb1-43bc-a815-a9eb.dynamic-ip6.hinet.net.
 [2001:b011:3808:d269:8bb1:43bc:a815:a9eb])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628f8e7sm20938754b3a.48.2026.12.28.19.11.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 19:11:07 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Rasmus Villemoes <ravi@prevas.dk>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 2/4] test: py: check mkimage -E on a FIT with an image of
 one byte
Date: Tue, 29 Dec 2026 03:07:49 +0000
Message-ID: <20261229030840.1382131-3-aristo.chen@canonical.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test which runs mkimage -F -E on a FIT whose first image has one
byte of data. The FIT has no hash nodes, so mkimage adds no space for
hashes, and the FIT has no free space of its own when its data is
moved out. Check that the data of each image is where its data-offset
and data-size say, and that mkimage gave back the room that it took:
after its strings the FIT is only padded to a multiple of 4 bytes.

Without the previous commit mkimage fails with "Bad parameters for FIT
image type".

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 test/py/tests/test_fit_external_data.py | 88 +++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 test/py/tests/test_fit_external_data.py

diff --git a/test/py/tests/test_fit_external_data.py b/test/py/tests/test_fit_external_data.py
new file mode 100644
index 00000000000..5277370ca10
--- /dev/null
+++ b/test/py/tests/test_fit_external_data.py
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: GPL-2.0+
+# Copyright 2026 Canonical Ltd.
+
+"""Test mkimage -E, which moves the data of the images out of a FIT
+
+mkimage -E replaces the data property of each image with the offset and the
+size of that data, which it writes after the FIT. For an image of a few bytes
+these two properties take more space than the data gives back, so the FIT
+needs room for them.
+
+The test only uses the host tools, not the sandbox.
+"""
+
+import os
+import struct
+
+import pytest
+
+import utils
+
+ITS = '''
+/dts-v1/;
+
+/ {
+    description = "external data test";
+    #address-cells = <1>;
+
+    images {
+        small {
+            description = "one byte";
+            data = [5a];
+            type = "firmware";
+            arch = "sandbox";
+            compression = "none";
+        };
+        kernel {
+            description = "kernel";
+            data = "kernel data";
+            type = "kernel";
+            arch = "sandbox";
+            os = "linux";
+            compression = "none";
+            load = <0x40000>;
+            entry = <0x40000>;
+        };
+    };
+
+    configurations {
+        default = "conf-1";
+        conf-1 {
+            kernel = "kernel";
+            loadables = "small";
+        };
+    };
+};
+'''
+
+
+@pytest.mark.boardspec('sandbox')
+@pytest.mark.requiredtool('dtc')
+@pytest.mark.requiredtool('fdtget')
+def test_fit_external_data_small(ubman):
+    """The data of an image of one byte can be moved out of the FIT"""
+    mkimage = ubman.config.build_dir + '/tools/mkimage'
+    its = os.path.join(ubman.config.result_dir, 'ext-small.its')
+    itb = os.path.join(ubman.config.result_dir, 'ext-small.itb')
+    with open(its, 'w', encoding='utf-8') as outf:
+        outf.write(ITS)
+
+    # The FIT has no hash nodes, so mkimage adds no space for hashes, and
+    # the FIT has no free space of its own when its data is moved out
+    utils.run_and_log(ubman, [mkimage, '-f', its, itb])
+    utils.run_and_log(ubman, [mkimage, '-F', '-E', itb])
+
+    with open(itb, 'rb') as inf:
+        fit = inf.read()
+    # mkimage gives back the room that it took: the FIT ends with its
+    # strings, padded to the multiple of 4 bytes at which the data starts
+    hdr = struct.unpack('>10I', fit[:40])
+    start = hdr[1]
+    assert start - hdr[3] - hdr[8] < 4
+    for name, data in (('small', b'\x5a'), ('kernel', b'kernel data\0')):
+        offset, size = [
+            int(utils.run_and_log(ubman, ['fdtget', itb, '/images/' + name,
+                                          prop]))
+            for prop in ('data-offset', 'data-size')]
+        assert size == len(data)
+        assert fit[start + offset:start + offset + size] == data
-- 
2.43.0

