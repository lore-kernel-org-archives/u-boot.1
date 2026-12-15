Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61D2606A339
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fT7Yo0ld;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDWqtAZo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3A3680E21;
	Tue, 15 Dec 2026 00:45:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KPK5rabPQsoT; Tue, 15 Dec 2026 00:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1026280E28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295532;
	b=QVXFsWiwcEFOrLSCYOIVmG2cDCQBFLN9pPyD6AjSI5Z2GiiOyc4XbQ2+rpoQ8nvsRB3I
	 RYp5L4jxvxpr9Yd0MuxMDBh5JWisTcWNzZb6OqhAQzIstezfvy5KGFsI6DXYNVO2DyEXd
	 tBZWPMh0m/XWCABf0UjP2yxV0lgFvH2ZhmoJ4NKgRFT119+3phRswMuEMWYxpgct3RmBa
	 e97GD67BOBGPVkz3o6gGMLQk4VjnUaGgvJShnya0sIJZuVvf33O8sTv/cJRwLQ65ylWB5
	 MdBh5vOANcGCYvqXIXu/ImB7knseFq5VBDzIfWE0qtZmuAdOJbWePoEXFZXS4gHT8/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=CvvCdWJoecoJDmR9gFCE/BXWgQwAsseEaH7/j7EkWJM=;
	b=QvQV/J+KkE4CWV5hE3rrUqVDBEpJ16QgBC2/+vCcjeeqouMfAEHv91c8/OrCbRy5BVzx
	 jGD6Uf9qH8tQLQ1LGNfXrPziJeOs2uDeOl9FCeE9ZP/Lf7sYhL+lboeLTjaCrId6ePdHA
	 Av8vYFoZUmx2jIM/cebqtuGZ8uvwqaSn7iK3NZ0vykdJIGl4zgDLTpHFhKqAGfhjsWaim
	 p4+1D/Et/V1uqYIO9fEXT3uVILYQJQeI/R248t4/2Lx7GxpLzpsrlhtuQApv+qxuJDbLh
	 TAfbhZfQMg9oEWFNQ0b70J0UmBQpVNQt9C4tdSMwz4LGYx9LINIuVpqB6f+Uuugo+6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295532;
	bh=CvvCdWJoecoJDmR9gFCE/BXWgQwAsseEaH7/j7EkWJM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=fT7Yo0ldNHYiC36Drb3Sge9sCcFgYdog9J1ZJHjObmBm1h+shOaPQ7kXkjiD5WBNB
	 JbNqXD6cmyb/30+/oxgF6OD7YytUeUOw7+LB6jlv1iRvvox69QwmH75ysTwMOv8Jdy
	 b15QXan8AVE++i0x6BApIoCf8ItE2Mzn6xzYzDSPY5MFRta/d9BnjEEqgUP4QtOeG6
	 xGBvuBQyEduQ1YTasGenhrveshGh5HkVxlyTcMG+QecGwuw0uXdvr7YlTG7MjNHSEE
	 TWMp7H8OiTj3/ieYcoMXsQskrotsC6oDYIKZ778YZcuFdyCSlXKSQg8aipd9Rbn4zE
	 Z8GtaIPOvsUKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1026280E28;
	Tue, 15 Dec 2026 00:45:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B5A14EE8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9BA9F40572
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wxC7iaTu4so2 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5DF240563
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=jDWqtAZo
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E5DF240563
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6D3834555B;
 Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B4DA01F01567;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295394;
 bh=CvvCdWJoecoJDmR9gFCE/BXWgQwAsseEaH7/j7EkWJM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=jDWqtAZoZrvRbpmA93GNdsLe0SGsIoYfyfxmRZmnqtlpmG4N3XbO7jVCNF93D0pZ3
 qOIl/5N/Ty0e384TvL6oD6GYUV3I8Y1DnSKiaOtMCn+BphnJ23W169beMYJTmmkCFX
 XwbTu9vSvyEJNmI9Ebt+LJRMPZuuNF16BM8riKSI1kLd0kPJh2iX/uHv86tOnh3bp2
 xQJz/xAj6X8ZMNzmY/nuVPzcjJwjy6w39xlup2Uo4aZHSqOqDR4pk+fKuWPnrBzf8j
 h1QXQnOCng17xqcKouvrB4PzDXrwsJvawxnylAwq8JFuNipgwL0R5lz1wPEkemV6mq
 sBOWtEUQfu/Gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 48F1053E5D;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:43:12 +0100
Subject: [PATCH v4 4/4] test: button: add test for monitor subcommand
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-button-live-monitor-v4-4-c525e7dfac94@protonmail.com>
References: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
In-Reply-To: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Heidelberg <david@ixit.cz>, 
 Simon Glass <sjg@chromium.org>, Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797295391; l=2955;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=oCzKcR3ZV9eaCJxkPWQAVgykANFI+APggxZticWUBv0=;
 b=ipXCT+zIYJP79dPex4nR5XmWWgWIgafjNdVB7Ftqv1eidxffpVMHcyEUaqOyExkqdLX5CKOtT
 A9H2Q8xUWG5DObjr/vA9UacYWB/5M3rcOBwNm1rrLjur663v5GptIqA
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 00:45:17 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Check that 'button monitor' shows the state next to each button: set the
GPIO behind button1 and check that its line reads 'on' then clear it and
check for 'off'. Also check that the command returns 0 after its timeout.

Check that a timeout of 0 runs until Ctrl-C is pressed using a raw
terminal so that the character reaches the command instead of killing
sandbox and that an invalid timeout is rejected.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/py/tests/test_button.py | 47 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/test/py/tests/test_button.py b/test/py/tests/test_button.py
index f3f68169e14..8418da1085d 100644
--- a/test/py/tests/test_button.py
+++ b/test/py/tests/test_button.py
@@ -2,6 +2,8 @@
 
 """Tests for the button command"""
 
+import re
+
 import pytest
 
 @pytest.mark.boardspec('sandbox')
@@ -37,3 +39,48 @@ def test_button_return_code(ubman):
     response = ubman.run_command('button nonexistent-button; echo rc:$?')
     assert('not found' in response)
     assert('rc:1' in response)
+
+@pytest.mark.boardspec('sandbox')
+@pytest.mark.buildconfigspec('cmd_button')
+@pytest.mark.buildconfigspec('cmd_gpio')
+def test_button_monitor(ubman):
+    """Test the live monitor shows each button's state and exits on timeout"""
+
+    # Each line is the label padded to 15 characters, a space, then the state
+    ubman.run_command('gpio set a3; gpio input a3')
+    response = ubman.run_command('button monitor 200; echo rc:$?')
+    assert('Button monitor' in response)
+    assert(re.search(r'^button1 {9}on\b', response, re.M))
+    assert('button2' in response)
+    assert('rc:0' in response)
+
+    ubman.run_command('gpio clear a3; gpio input a3')
+    response = ubman.run_command('button monitor 200; echo rc:$?')
+    assert(re.search(r'^button1 {9}off\b', response, re.M))
+    assert('rc:0' in response)
+
+@pytest.mark.boardspec('sandbox')
+@pytest.mark.buildconfigspec('cmd_button')
+def test_button_monitor_ctrlc(ubman):
+    """Test that a timeout of 0 runs until Ctrl-C is pressed"""
+
+    # Use a raw terminal so the character reaches the command
+    # (sandbox turns Ctrl-C into SIGINT)
+    ubman.restart_uboot_with_flags(['-t', 'raw'])
+    try:
+        ubman.run_command('button monitor 0', wait_for_prompt=False)
+        ubman.wait_for('Ctrl-C to quit')
+        ubman.ctrlc()
+        response = ubman.run_command('echo alive')
+        assert('alive' in response)
+    finally:
+        ubman.restart_uboot()
+
+@pytest.mark.boardspec('sandbox')
+@pytest.mark.buildconfigspec('cmd_button')
+def test_button_monitor_bad_timeout(ubman):
+    """Test that an invalid monitor timeout is rejected"""
+
+    response = ubman.run_command('button monitor abc; echo rc:$?')
+    assert('Button monitor' not in response)
+    assert('rc:1' in response)

-- 
2.56.1


