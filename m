Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80733606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 00:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PW/+m3wf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncxLCGtP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A83240B56;
	Sat, 26 Dec 2026 00:32:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l25kYcQNWj8y; Sat, 26 Dec 2026 00:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8940440B45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798245122;
	b=bfnss+p52WuJhuQQOhbo0y7SvRXsh+KBs4egR8Ac/6EvsyAykhPUj32b6rPzm32gsg49
	 1MDjbLqq4vdMGdhbLTDiEO+2a1n1OjjpPG/kMb5TBIo0GL0gfM6A4Te/J5xAn0eKWrIER
	 Pkx5rniFxoJ9V/f0zIA4akaX/2uZKghSmhermw4Zv4HuT4o1e8PiI0WIvtLuUQg6Z3ENa
	 cuD0GlYHCanEwkrL2wdK59uWTVmFy25kiqucCxhFtegaPj2PXWE6/wzE0DHh8LpXicxj3
	 1rCm/Kact/O796nLELhReBNw5cdAGwji1iUChrWCErkfsDbrrscxBueqD7d2f3D/Hpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798245122;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HNeneImyRCJzlCttQmkacDMczdlGWUQ4HLd2vQIwo9I=;
	b=fGFvukUbEsaaZoj43h/L1Zhrsjn956uYVc27eC9yeCEaUgkcJn8mUjYVfJqozrgjB6rk
	 hU+dRuBdGbIhIg98rf3Fpt2VVI8u0hNNmCpuaT2Oazf8TfnM41kXuCAtUXMZchDU3JzQC
	 /dQ1nVdrMLrmvdl4ikcWNsg6dCJOLmnwoa4OA5Nn9tv7d8ObXdEAjZPk111SKylL/7nwt
	 8jiBm4jSHdO0vPMH/iRWpQT36Jl2G8Bs7FPE4xxQQRKQgIE/17sAmmKCc2r7DI7MSRfpi
	 G/Af2MQFsnUDBRTWqMsdzq1/hd1vPvFzJJzgBarsVm9mduMA5aHwxOzv5kzMSL4ePyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798245122;
	bh=HNeneImyRCJzlCttQmkacDMczdlGWUQ4HLd2vQIwo9I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PW/+m3wfk345+VFmPmY70QNq7QjCn4PZOFMnaV+RBh1gyEBqgcD/CLjF3Fi1WtTVv
	 H/LASkskiDyj4mVsDZRnnFoBWl9dKfOyi6HlRbqVWrvM3rNmjyT0i7ADYqFe1xRL2T
	 OFWzCtXUcHRLRm1F8ZUALLwjk/8nYiLWf+AXiEYC6TCDdQz2m0WwoDdspURA8O4WVm
	 p0GYyU7PxqiyTmcCZ5jCrAdSDZ2JoRbRcqJ/RDTwO3G8v0y/Dl9ibGBrOaG7pSG9h8
	 +533A7MiLrkTUOO11UfnPpdrcrq6KAM9aEO7yZhJWsJlMhe9P0RAHzmiHTlqNFYjCS
	 M+seuPIveITYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8940440B45;
	Sat, 26 Dec 2026 00:32:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DDEC7266
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C44874009D
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ECko2TqGdwbA for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1460440042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ncxLCGtP
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1460440042
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:52 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-866af72be6cso541099a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798245112; x=1798849912;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HNeneImyRCJzlCttQmkacDMczdlGWUQ4HLd2vQIwo9I=;
 b=ncxLCGtPr/F55rFnrVWyMOIdV2F6IDAtiIyDICqemcTQq7QId1eNWBrJnbpO0Sk5yz
 bCvAhc0WOizfpr5I9EpqvaqQxLUNLZL3JQs+ZhOzuO4PFTN2b6xxnNWAau0oTxHcjBZ6
 lgc8IPEnC5geissFfdN9DyLoRavnNdDy6pxDFTKH8rjByZvkMUKAJl29BP3tUk4ztMIu
 um80XkDzhOSyPdtZgNEowK3MEh1BMp8AmpdXgAe49oDa7GD8gk4+Lg6KtcIb56ptaoE4
 +19KvUnBOeVs8enYVNlQKvuSLozgn3BvW+ZzIojo/tyz0eBmh4bOPpEmDpQ7Y5yWxt71
 +57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798245112; x=1798849912;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HNeneImyRCJzlCttQmkacDMczdlGWUQ4HLd2vQIwo9I=;
 b=M6/dxzc7f1kSTnYf+fCNAyEuf5unWpYQsqGhGusPsGh4pvdqI4e+KHb0JA/0c/wMKy
 OG4kjoM83yvlAGVZAsEgoHn4su6vyBfUhYG2H8SdQ6v5d0TYgOYJdUpcUPCBBwl8FVDu
 ND1hUZg2ose0jDR1ayVm5eie1D6t0fMcOeeed54Z3iqaTQsk+9rZWeUbJrZZkhIBVats
 GaK/mVWgzO+CK7EA1dRAvc+93d/0myN8KIo3zKP0cOq9+XL1CbTeUwGxr6qsRn5Y6P/e
 MTB9si7WjQAS7AuVDzI1s3eN4pn1+dQmTAu74Tfm9PaUp67KjrlyqqXUELMEUhUUpyKq
 0cvg==
X-Gm-Message-State: AB4q+uEmVOrlt1I4dJ9bHlHxX0CdtrOhrvBYGsTR6FpiUNJl9dlphItx
 YHK4nMm6JZREYla7BJhY1Rc4cBL3Tu80xnmwIFh9CX865A6b5a0GMIVr
X-Gm-Gg: AZFdTZfEsoxfxCWz04TcK/s2U883owbvlNsMbbiXn26nbcrE+wZgxGzojqPywB2kaCu
 Z0jCyt2wpY2PaYISqKeVBYFzsLwEAtYAycPqXd0wD1ejTUAZuKFEMIkN5T1kGzqty67WPyzvmv1
 7EjH8T798xXtPY0wjVXKUDSpSFXzSoKurPAZsaFejQ+XqUHYel1x+zk9x0wd4xmC/AB9uPo8nwG
 TwOft5gtuyonGd5Ca7zs1D7Zxj++aCOW/qRR3Z9AK3GsRpJHSPVD/vnyobpuxh7ukOckLSEYSvM
 /wSEFhcQhiso2L8f2jya+PtKVKQiQGmqxisLLlWcoIwY+rRYS6lLxPBaci/M9XVv6iO3Nn7JZFW
 jZ7QxSn49Bot+2jKu8ZUne4xms3fDv6sGUSAB/u7xZvEgRpyrZJVJjQjMOutLtYBmpX2B/8V19R
 aLat/IkDnlGz8chaJ10LG96z1L4vf5rtFDx7leMys0l/3LQR3rc8af8oyh04Xai771CadwsuMlu
 e9DI2OMhu7CQBO+OJ1Dk8IZclxd478E14fILqirB9DBehv+CLbSaOx4HDYmx29fX+LIThtGerYm
 uimXbbkNj55TbHx0E5D6/VW2ublpvcOR9/0bWqOAEX+spHsInMZtfx78ltODWU9MgwnO+WlzEV7
 AkarrKW4HsYZjiB+y4TjSgBqT5CH+t5DNjZIakkXMrK+h3E31CWpJtff9yHrA5Q/iA6uWuOrDN0
 LdxKAE3xupDDI6aZ9yh2MN6F0TuNR20BiAfBMZ/Rbw1o9sGkXhf4XZp87pfg1N96iGQ74HO9WN9
 eaK
X-Received: by 2002:a05:6820:83cc:10b0:725:34f5:39ba with SMTP id
 006d021491bc7-73ac43d898amr6649399eaf.20.1798245111712; 
 Fri, 25 Dec 2026 16:31:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm15711805eaf.2.2026.12.25.16.31.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 16:31:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 25 Dec 2026 17:31:40 -0700
Subject: [PATCH 5/5] test: dm: check lwIP boot progress across DHCP
 handoffs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-submit-lwip-boot-progress-v1-v1-5-3dc5360e24a4@gmail.com>
References: <20261225-submit-lwip-boot-progress-v1-v1-0-3dc5360e24a4@gmail.com>
In-Reply-To: <20261225-submit-lwip-boot-progress-v1-v1-0-3dc5360e24a4@gmail.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Igor Velkov <iav@iav.lv>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Watch show_boot_progress() in the sandbox DHCP handoff test. Unlike
the bootstage report, this callback sees duplicate notifications, so
it can catch a nested transfer reporting success or failure before
the command finishes.

Check the events for a successful retry, an exhausted retry budget
and an address-only request following earlier file transfers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 configs/sandbox64_lwip_defconfig |  1 +
 test/dm/lwip_dhcp.c              | 41 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/configs/sandbox64_lwip_defconfig b/configs/sandbox64_lwip_defconfig
index 0e92728533f..40839966a5f 100644
--- a/configs/sandbox64_lwip_defconfig
+++ b/configs/sandbox64_lwip_defconfig
@@ -1,5 +1,6 @@
 #include <configs/sandbox64_defconfig>
 
 CONFIG_SANDBOX=y
+CONFIG_SHOW_BOOT_PROGRESS=y
 
 CONFIG_NET_LWIP=y
diff --git a/test/dm/lwip_dhcp.c b/test/dm/lwip_dhcp.c
index f6af57a3647..4f144f6c78c 100644
--- a/test/dm/lwip_dhcp.c
+++ b/test/dm/lwip_dhcp.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Copyright 2026 James Hilliard <james.hilliard1@gmail.com> */
 
+#include <bootstage.h>
 #include <command.h>
 #include <dm.h>
 #include <env.h>
@@ -36,8 +37,27 @@ struct dhcp_handoff_test {
 	u32 tftp_server;
 	u32 tftp_local;
 	char filename[128];
+	int progress[4];
+	unsigned int progress_count;
 };
 
+static struct dhcp_handoff_test *handoff;
+
+/* bootstage.h defines the callback as a no-op macro when disabled. */
+#ifndef show_boot_progress
+/* The bootstage report keeps only the first occurrence of each ID. */
+void show_boot_progress(int val)
+{
+	if (!handoff || abs(val) < BOOTSTAGE_ID_NET_START ||
+	    abs(val) > BOOTSTAGE_ID_NET_DONE)
+		return;
+
+	if (handoff->progress_count < ARRAY_SIZE(handoff->progress))
+		handoff->progress[handoff->progress_count] = val;
+	handoff->progress_count++;
+}
+#endif /* !defined(show_boot_progress) */
+
 static int dhcp_handoff_reply(struct udevice *dev, struct dhcp_msg *request)
 {
 	struct eth_sandbox_priv *priv = dev_get_priv(dev);
@@ -242,6 +262,14 @@ static int dhcp_autoload_retries(struct unit_test_state *uts,
 		ut_assertok(do_dhcp(NULL, 0, i == 1 ? 3 : 1, argv));
 		ut_asserteq(2, test->discovers);
 		ut_asserteq(2, test->tftp);
+		if (CONFIG_IS_ENABLED(SHOW_BOOT_PROGRESS)) {
+			ut_asserteq(4, test->progress_count);
+			ut_asserteq(BOOTSTAGE_ID_NET_START, test->progress[0]);
+			ut_asserteq(BOOTSTAGE_ID_NET_NETLOOP_OK,
+				    test->progress[1]);
+			ut_asserteq(BOOTSTAGE_ID_NET_LOADED, test->progress[2]);
+			ut_asserteq(BOOTSTAGE_ID_NET_DONE, test->progress[3]);
+		}
 		ut_asserteq(0x01010205, test->tftp_local);
 		ut_asserteq(IS_ENABLED(CONFIG_BOOTP_SERVERIP) ||
 			    IS_ENABLED(CONFIG_BOOTP_PREFER_SERVERIP) ?
@@ -258,6 +286,11 @@ static int dhcp_autoload_retries(struct unit_test_state *uts,
 	ut_assertok(env_set("ethact", "eth@10002000"));
 	ut_asserteq(CMD_RET_FAILURE, do_dhcp(NULL, 0, 1, argv));
 	ut_asserteq(1, test->tftp);
+	if (CONFIG_IS_ENABLED(SHOW_BOOT_PROGRESS)) {
+		ut_asserteq(2, test->progress_count);
+		ut_asserteq(BOOTSTAGE_ID_NET_START, test->progress[0]);
+		ut_asserteq(-BOOTSTAGE_ID_NET_NETLOOP_OK, test->progress[1]);
+	}
 	ut_asserteq(0, test->tftp_failures);
 	ut_assertnull(netif_default);
 
@@ -332,6 +365,12 @@ static int dhcp_handoff_check(struct unit_test_state *uts,
 	};
 	ut_assertok(env_set("autoload", "no"));
 	ut_assertok(do_dhcp(NULL, 0, 1, argv));
+	if (CONFIG_IS_ENABLED(SHOW_BOOT_PROGRESS)) {
+		ut_asserteq(3, test->progress_count);
+		ut_asserteq(BOOTSTAGE_ID_NET_START, test->progress[0]);
+		ut_asserteq(BOOTSTAGE_ID_NET_NETLOOP_OK, test->progress[1]);
+		ut_asserteq(-BOOTSTAGE_ID_NET_LOADED, test->progress[2]);
+	}
 	ut_asserteq(0, test->rx_error);
 	ut_asserteq(ETH_PACKETS_BATCH_RECV, test->rx_packets);
 	ut_asserteq_str("1.1.2.3", env_get("ipaddr"));
@@ -444,7 +483,9 @@ static int dm_test_lwip_dhcp_handoff(struct unit_test_state *uts)
 	sandbox_eth_set_priv(0, &test);
 	sandbox_eth_set_tx_handler(1, dhcp_handoff_tx);
 	sandbox_eth_set_priv(1, &test);
+	handoff = &test;
 	ret = dhcp_handoff_check(uts, &test);
+	handoff = NULL;
 	sandbox_eth_set_tx_handler(0, NULL);
 	sandbox_eth_set_free_pkt_handler(0, NULL);
 	sandbox_eth_set_priv(0, NULL);

-- 
2.53.0

