Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7BF606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RpuHG+pt;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FzdSh7bw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89ED160F35;
	Thu, 17 Dec 2026 12:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ewEs8YX2fVp0; Thu, 17 Dec 2026 12:28:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE59460F2F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510538;
	b=HOU9BwCGgBnXKiPgHDpPkRjvEQY2GFlj0cyXJQX3PkE9SSOPcv5i8Ub+bEMdpqLZy16M
	 UfBa6WXMv7m7gM0BXg4+IErdrATBPpQGq8o0PdLhMEuHDIMx3+bhfTr+LdlY1pONQc2h0
	 34jiKbhgNtetz9Y2m7bWqeQNPbaUnxharUwzpVfJlr9k3noqkcW273x2z9Gdfsy7GQAGp
	 Pc14EZjXEuK0oDTrQE+nUPUnGYC2vkMYOBGjjP8is1KGnhpnHpSuFX1EkHzW3+G9CqEcI
	 WWr5gqHK+9C0RBlWHiXUcWEAxQZxJ/gh52vxMIvT1H3ECmYJU/bwaz/Wds9vpMGdenA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=c6RIEaxI0tqXSzQ3qmG0UtkTmgKJR9wmqTkX7ok7lSI=;
	b=byY1RVTnSXQYfD50VZ0xhPU/dcwZ/01vRYhsRG15V2zJyyY0UBnH1MWrPMTm64LX2sZ1
	 sDmGnBQOQDu5ILHvcDqZt3yvzQgrHC9RX9eYdh33SvAmZ90gHxl6KvLhNUqwSM76HdOaP
	 D1i/eUUUHj3eG/VspjOsZ+iqHAh7NNyzh03R91i4GlKl2fuxEGW/U6jt1cQ2lufwMQAzk
	 YbIO6PoUuPZZ+91QNhYPm8I77Y4kRkP0JqHOxC58eqEa9y0ZzVdlK7waZTFJNPdus2vYQ
	 4IbDE3DQRRmFrAxInU/SNWr4YVQo3iKZuFxDS73aPmZbjzVANiEeMLLumHya2YFN7eA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510538;
	bh=c6RIEaxI0tqXSzQ3qmG0UtkTmgKJR9wmqTkX7ok7lSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RpuHG+ptXQ0w2J0rHxUMuVphUgihi9wmKsmeH4UN8sM2cJfNlplstOlnC6kqypv2K
	 7VwTN0p2QLVTVW1JlpjRqFkogpBzh/bnnJKy79RfPvlIrCwjvF7Z+LhlFz1g+T+e0g
	 7kbTCoxZ7AKlE/VhwIFJpNl6IfwbuW22MRApFum9KFltqFvIj7iTWfm3i7v9w9Q9hG
	 lg8UlIBvPrnhMX0neq1uMXobwV2VGUqqyJCWym+Cj+YKC6nZEclmq42xR11x0cNWf3
	 xzGbTuk+HTKDw49BBm/mpqk5Mfrtxt++6aNjRqXz9/M3weUGaD7aRaJiaimceFf7HW
	 fsg+QOrtxH0OQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE59460F2F;
	Thu, 17 Dec 2026 12:28:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 585B275E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 561CF8217D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3eJtB-j4pDyJ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 545578221C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=FzdSh7bw
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 545578221C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:54 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so398606f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510533; x=1798115333;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c6RIEaxI0tqXSzQ3qmG0UtkTmgKJR9wmqTkX7ok7lSI=;
 b=FzdSh7bwbGPmSWhfM/4n+Qe/Bx6ubWKPxG+Cq1Y47btW8eBydWvAOEYo0fBQHWrL8G
 kTwBtL0V+kl55YRmRaF1L6sL0A/rgcCkqg7TJaTot9Tby2h6UujauYBt9crZfZyOk0xa
 ByPR0Z39rZMQuqHeYginsxLoBAxtd3PWO59YN38OLbsvDK6ckTHVyfh3hsH7YXheYsA6
 Qa/000YF+/yYIZHZTNwJptLIh0X5qHz6cYU0REYBLW6mHLI06dDiqPuLWVakP/GGDAVk
 CGInsFj5ASaFR9Q7Ttfv+x9Ha2Ch2y5Z1d3oOZdDjW7ineBk+DftfZUn8hPjp40JB11B
 2vdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510533; x=1798115333;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c6RIEaxI0tqXSzQ3qmG0UtkTmgKJR9wmqTkX7ok7lSI=;
 b=ANheBc0ksDVlHmxTeqJtfFNOzen2GufURqeVxtOCwVGlek4X2FIAghX43uYLuAnOM0
 Mvc2J+3TMhDySapHZoL+5w9lZweMxlhqhIYYaZ/zd7Qwc4qfp0673qG7loraB+hi1BsJ
 M5XPM4UCvGnNDtbZj/dNwE/hPmJtreVCAslAaPas0hSjhfyKjHSjWxgWHqTEJcdm2goQ
 dia/9JT1MhRVywcngM5iqJCaBht2xsvC6ea5ZE8sS/7potJ9x/uzMEiqWqCNWnB4N2c+
 zYFBboYU2fNXp7IWPxKfhCHY/GFwLEJD5xRQm+5vY6Q8WHBRQZ+FMq6YHX2bJx2I2o0I
 KsfA==
X-Forwarded-Encrypted: i=1;
 AL+hErHhN9Wgn47TSw6DoZCPChgtbWA7LrsugmbT7sv7PfJGhpD7nUf95RJUHmPHNfm/zTe7dK8v6bo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGjAKv8VF0V/Kcfcr/foZVdLpPhmGg3yPsPpJJs0uF+9+Cg1VNU
 WdNZx7JI25AV4q89lHB2XuWdaGr2Z2Ixzw6rW+xwpFWaidCDL5MMCmU6P36fwfoHNxs=
X-Gm-Gg: AZFdTZc9u5uc3tAEYL52nhcDfCDVpigRaHKwnTgnhgK+cAcxPt0ZR1jZGCYmS5DkOvx
 9IXZkEjGyklRJ0aM9SZylsoJE/qjdeE2KTJaccxLk0ZVOahiW0pUGbQIeg9j7h/IZTPPkR7ZdwZ
 s3ouCSoZNMa+fMkdSufACV3bbrjavxX6OGIzah8mEDfpZo8Bz8ebT8VMivYyf6YF8XqDNxhAzud
 TXvyEhDftQkEc+Wyf7hnvrm37FNbkEKRqWbKCFZPGvI45Q2qweO0dQIXw+UkqiWG8VJ9HtlAjXq
 B4z0IXXsIyDU/qRngEO7AtDkwiQ+9vM6LI7xjlrj97iJj87aGW9BfO+hpFK4ItLoDd8LtnN41lB
 4sQQ0yJDKYlbxn0t0H5/840I3gnyM0kC4rRzdVxjSQtp2UBinkI7k1pKUt7wvEgT+8K73ghTaBO
 S8WQiP7DaTTW3wsUdGlWxrDEtTopGnU6S5yPbkQaD4mfEr4KvV60VJXnbEveM8miVOcofY1BZeP
 MCFpzMZdyZ8ZGE5QqwuJEwMHkuLwkbuggV2pY5g3055lmUS8k0pUI7T7m478+GTvp0v6Z8eohBI
 6gWjaZh9qyYINkIIhlZ+ghs+LQ602/fY+En+SdnSJA95jRwjk3rlh8vtZayI9wQ1teM8f5AfIuB
 iU6U33sWJMUjKCsCbRoGLfWT+4le8H4OfqyuW5oxubSmh5ID2rJbkK5qEL9HvOln/cI+kTLZTnr
 Gdb8f8idz9uxY73N3uk3gzRyPqcVU9g7bpSemxuSfHBPnVeBHVf+P/JgVnjq0RLP/zJCnwCjbZg
 YIshNuFlnep83RnkGlH4F5NhgtooGHruW5KmbQaLLsIguwTRByvLgEOasr03ZJsm2Uho9SSHmLZ
 HmgzCwbSDsUGdqHN6sTSqhXjXSqiKeu5cnqbtvyELfPs1CwNwFgdvir3Qp1HXyN5EY+C/zaPlwO
 FGLxdE98ajC5XpovADIaVflYjEvAVIJQ/XjSKD1nqd01CKxm/Sxr71N52OGi+ttOYSanSGM080B
 ilE4Na7TR/TbogkAMvhi5qeMloU6GL88w=
X-Received: by 2002:a05:6000:2882:b0:4eb:1759:1cd4 with SMTP id
 ffacd0b85a97d-4ec1de58203mr3375626f8f.23.1797510533241; 
 Thu, 17 Dec 2026 04:28:53 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:52 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 15/15] test: py: test invalid certificate lengths in signed
 images
Date: Thu, 17 Dec 2026 14:27:10 +0200
Message-ID: <20261217122750.2860410-16-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
References: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ana Bobillo <anabobillo3@gmail.com>

Add a Secure Boot test with two signed images whose first certificate has
an invalid length: zero, which made efi_image_authenticate() loop
forever, and one larger than the certificate table. Both images must be
rejected.

Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Acked-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 test/py/tests/test_efi_secboot/conftest.py    | 31 ++++++++++++++++
 test/py/tests/test_efi_secboot/test_signed.py | 36 +++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/test/py/tests/test_efi_secboot/conftest.py b/test/py/tests/test_efi_secboot/conftest.py
index 0755497d46d3..9858dd36f17e 100644
--- a/test/py/tests/test_efi_secboot/conftest.py
+++ b/test/py/tests/test_efi_secboot/conftest.py
@@ -4,11 +4,36 @@
 
 """Fixture for UEFI secure boot test."""
 
+import struct
 from subprocess import call, check_call, CalledProcessError
 from tests import fs_helper
 import pytest
 from defs import *
 
+
+def set_cert_length(src, dst, length):
+    """Copy a signed image, setting the length of its first certificate.
+
+    Args:
+        src: Path of the signed image.
+        dst: Path of the image to write.
+        length: dwLength to set, or None for one past the certificate table.
+    """
+    with open(src, 'rb') as inf:
+        data = bytearray(inf.read())
+    pe_off = struct.unpack_from('<I', data, 0x3c)[0]
+    opt_off = pe_off + 24
+    magic = struct.unpack_from('<H', data, opt_off)[0]
+    # The data directories follow the PE32+ or the PE32 optional header
+    dirs_off = opt_off + (112 if magic == 0x20b else 96)
+    # The certificate table is data directory 4
+    cert_off, cert_size = struct.unpack_from('<II', data, dirs_off + 4 * 8)
+    if length is None:
+        length = cert_size + 8
+    struct.pack_into('<I', data, cert_off, length)
+    with open(dst, 'wb') as outf:
+        outf.write(data)
+
 @pytest.fixture(scope='function')
 def efi_boot_env(request, ubman):
     """Set up a file system to be used in UEFI secure boot test.
@@ -118,6 +143,12 @@ def efi_boot_env(request, ubman):
         # Create a corrupted signed image
         check_call('cd %s; sh %s/test/py/tests/test_efi_secboot/forge_image.sh helloworld.efi.signed helloworld_forged.efi.signed'
                    % (mnt_point, ubman.config.source_dir), shell=True)
+        # Create signed images with an invalid certificate length
+        set_cert_length('%s/helloworld.efi.signed' % mnt_point,
+                        '%s/helloworld_certlen0.efi.signed' % mnt_point, 0)
+        set_cert_length('%s/helloworld.efi.signed' % mnt_point,
+                        '%s/helloworld_certlen_long.efi.signed' % mnt_point,
+                        None)
         # Digest image
         check_call('cd %s; %shash-to-efi-sig-list helloworld.efi db_hello.hash; %ssign-efi-sig-list -t "2020-04-07" -c KEK.crt -k KEK.key db db_hello.hash db_hello.auth'
                    % (mnt_point, EFITOOLS_PATH, EFITOOLS_PATH),
diff --git a/test/py/tests/test_efi_secboot/test_signed.py b/test/py/tests/test_efi_secboot/test_signed.py
index 9e6d3fdf8d86..d14f9b795d57 100644
--- a/test/py/tests/test_efi_secboot/test_signed.py
+++ b/test/py/tests/test_efi_secboot/test_signed.py
@@ -378,3 +378,39 @@ class TestEfiSignedImage(object):
                 'printenv -e -n PK'])
             assert 'Failed to set EFI variable' not in ''.join(output)
             assert '\"PK\" not defined' in ''.join(output)
+
+    def test_efi_signed_image_auth9(self, ubman, efi_boot_env):
+        """
+        Test Case 9 - Secure boot is in force,
+                      the length of the certificate in the signed image
+                      is invalid.
+                      Must be rejected.
+        """
+        ubman.restart_uboot()
+        disk_img = efi_boot_env
+        with ubman.log.section('Test Case 9a'):
+            # Test Case 9a, certificate length of zero
+            output = ubman.run_command_list([
+                'host bind 0 %s' % disk_img,
+                'fatload host 0:1 4000000 db.auth',
+                'setenv -e -nv -bs -rt -at -i 4000000:$filesize db',
+                'fatload host 0:1 4000000 KEK.auth',
+                'setenv -e -nv -bs -rt -at -i 4000000:$filesize KEK',
+                'fatload host 0:1 4000000 PK.auth',
+                'setenv -e -nv -bs -rt -at -i 4000000:$filesize PK'])
+            assert 'Failed to set EFI variable' not in ''.join(output)
+            output = ubman.run_command_list([
+                'efidebug boot add -b 1 HELLO1 host 0:1 /helloworld_certlen0.efi.signed -s ""',
+                'efidebug boot order 1',
+                'efidebug test bootmgr'])
+            assert '\'HELLO1\' failed' in ''.join(output)
+            assert 'efi_bootmgr_load() returned: 26' in ''.join(output)
+
+        with ubman.log.section('Test Case 9b'):
+            # Test Case 9b, certificate longer than the certificate table
+            output = ubman.run_command_list([
+                'efidebug boot add -b 2 HELLO2 host 0:1 /helloworld_certlen_long.efi.signed -s ""',
+                'efidebug boot order 2',
+                'efidebug test bootmgr'])
+            assert '\'HELLO2\' failed' in ''.join(output)
+            assert 'efi_bootmgr_load() returned: 26' in ''.join(output)
-- 
2.53.0

