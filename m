Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956F2606A32E
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HL+cgL7Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX0V55Iu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E930A80D66;
	Tue, 15 Dec 2026 00:45:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IA7GbNyDfBkx; Tue, 15 Dec 2026 00:45:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49ACB80D62
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295522;
	b=VlNsd4dbtGMEDMF+3UQ2YXsFmYWMK/xIGLZKZgjqtL6P3KH201/SiyNU4Dm8YSJHLBAn
	 6r94mrSZf64Gj+yVJTuF+GzWo604C0zFL7UWprcH4CeCKIWC7nQrH35UGi4ZU30qxFvUJ
	 YSj/sMBHn7cKIjei5Z0QBcDrvce0H1MrS8iP/sjsJVXfyQWea0qaAwwE9lriQ9+7XufoV
	 WvpL5hzunEk70HYlE2DPDk8wbaZz6RfBEHwjExquU2ggLHcBcGE8iTMV+eckU0Wn6E/tN
	 3HJr/k7pjJbAt+J3VThM5YG4MoJYSA92czDzKixx063xN9ejAsFld4b+r03qKnBVPIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=FRAqXROMbZjkFTucwz7Wd8gBFktFbGIM+xyUEOmKFnU=;
	b=bwDSNcW/2JfqT5KvHC1Fyh7CE3uoRVoAYBs5tzgqvyQq7mZx0K4F78LuGPkwKL9kwiYO
	 dHU5icInaFAxZn6c7ccFcDJj7q3zpvCs73Aro+gWbsGuxjuFC4kP2OMwlM2wRZi2S8WOK
	 XqBO6X1SDNvf6EkVNj7fCr/97CW3E3DIy8ubLaG6c6RaKhjOfi6dIoXMx9kaEs0V4klZo
	 CBB2kjoWQglwSnwzM/Xethb7zXcuDyMpQ3u6WL42r3dTp5GkBmWktksJy0SgaDL88NtjW
	 6ulT+qPpfd0ZEHIhco+r63MsTbAky9M23bmjzJwM/0XoBswdLswuZByRQ5R1CWyDrdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295522;
	bh=FRAqXROMbZjkFTucwz7Wd8gBFktFbGIM+xyUEOmKFnU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=HL+cgL7YMF0j1iYrQzBUIQBar0u+McuZA97mko1j7OZcBF3gMgkBjPNmyJGEUVXmW
	 61dMXDc99mjCuu/84jSc1N01Qiv8ueUp7NFmjVvHMoisX+guSPLFiu13QN53w7KvuZ
	 V6w6qmYmf/Cps5v6bM3v7OaZr2tdtjp7X6sS4JeT+u5mw8uvuk9MquBSjz/2Giq0X1
	 B8TtsTCz8gPqb9LJKbdNhkESAiPLQM55VdqopT0XGpE/9khEd2tYNeOu4l6nWwhJaY
	 w8cxcUOxnUQD4RhK6BVE80IDbjUI+VQAe9w3neSdVIQpvuc9DtNUjULOCPXeUQ7FSg
	 Mg6jUsUGO7Ncg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49ACB80D62;
	Tue, 15 Dec 2026 00:45:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2482925C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2232F40560
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2hcghA9rUjYX for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:32:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CC6D4055F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=OX0V55Iu
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6CC6D4055F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E31F1600F1;
 Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 14E451F00936;
 Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797291128;
 bh=FRAqXROMbZjkFTucwz7Wd8gBFktFbGIM+xyUEOmKFnU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=OX0V55Iuoxom2mzu9aGvkFcZDTdu6nUYh9EbHZPADNEjKiOkoo3sam8MEqI11cYIh
 +7N4BdmfoO4x5eAz62+r27qAXQG/2DXr9ex11qIqBHQJVrUFJDUg67mzy5o+lfyF3F
 wGCkncfzg+3QncS4+EiHktVQF5aHTGYhoNIpatt1daWju6kMWMYow42Oj/Nw4cEwwl
 rOmSTZzl7992rqzdpHjRAwXkG0I+bCOQBG78ULvx3hBAeTdQLL+zuV3QRqmdwwoFPF
 40qeVVTpLO+ia9dKAAySagsPtO82YHG/LKR1ZC7ebYKW0i0Vcsq8NwSYrY+fWKFNVN
 yp6epOrpxyA1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 90C5A53DB7;
 Mon, 14 Dec 2026 23:32:07 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:31:45 +0100
Subject: [PATCH v2 1/2] dfu: expand ${...} env references in dfu_alt_info
 before parsing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-dfu-alt-info-env-expand-v2-1-c3dd6447f5cd@protonmail.com>
References: <20261215-b4-dfu-alt-info-env-expand-v2-0-c3dd6447f5cd@protonmail.com>
In-Reply-To: <20261215-b4-dfu-alt-info-env-expand-v2-0-c3dd6447f5cd@protonmail.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Tom Rini <trini@konsulko.com>, Sean Anderson <sean.anderson@linux.dev>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Antony Kurniawan Soemardi <linux@smankusors.com>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291126; l=1726;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=AaeD0RclJtZe2xskvX+vRk2bpEMrkRvjwiUWR94nLZU=;
 b=hEDQNm+P3CRCxNhDjFFzFNrhvM1NUzdqtMuY7uswAUiHpyMywUSAMFEoUUARxU1z0DiTHtEnp
 NrMmv6DiiQ9DOMLJGkDuAfX+y7cyRxAmaCxi58A+xcapKZGj1FmTloi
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

As dfu_alt_info is read via env_get() it needs to expand the ${var}
references using cli_simple_process_macros.

Pick the buffer size of DFU_ALT_BUF_LEN (1K) or the length of the string if
that is longer. Fail with -ENOSPC rather than parse a truncated string.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/dfu/dfu.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/dfu/dfu.c b/drivers/dfu/dfu.c
index 90d8b45ce8a..233e7a14844 100644
--- a/drivers/dfu/dfu.c
+++ b/drivers/dfu/dfu.c
@@ -6,6 +6,7 @@
  * author: Lukasz Majewski <l.majewski@samsung.com>
  */
 
+#include <cli.h>
 #include <env.h>
 #include <errno.h>
 #include <log.h>
@@ -15,9 +16,12 @@
 #include <dfu.h>
 #include <hash.h>
 #include <linux/list.h>
+#include <linux/sizes.h>
 #include <linux/compiler.h>
 #include <linux/printk.h>
 
+#define DFU_ALT_BUF_LEN		SZ_1K
+
 LIST_HEAD(dfu_list);
 static int dfu_alt_num;
 static int alt_num_cnt;
@@ -164,6 +168,7 @@ int dfu_init_env_entities(char *interface, char *devstr)
 {
 	const char *str_env;
 	char *env_bkp;
+	size_t size;
 	int ret = 0;
 
 	dfu_reinit_needed = false;
@@ -178,7 +183,17 @@ int dfu_init_env_entities(char *interface, char *devstr)
 		return -EINVAL;
 	}
 
-	env_bkp = strdup(str_env);
+	size = max((size_t)DFU_ALT_BUF_LEN, strlen(str_env) + 1);
+	env_bkp = malloc(size);
+	if (!env_bkp)
+		return -ENOMEM;
+
+	if (cli_simple_process_macros(str_env, env_bkp, size)) {
+		pr_err("\"dfu_alt_info\" is too long after expansion\n");
+		free(env_bkp);
+		return -ENOSPC;
+	}
+
 	if (!interface && !devstr)
 		ret = dfu_config_interfaces(env_bkp);
 	else

-- 
2.56.1


