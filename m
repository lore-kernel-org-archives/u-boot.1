Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED0E606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 00:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LlprOWE7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxAAnJBo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85EF56083B;
	Sat, 26 Dec 2026 00:31:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lHMC6DFcJ0aA; Sat, 26 Dec 2026 00:31:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B4D4E6064D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798245117;
	b=E4SuVfkstPY2UfdlddaqVbQ1m/avL8y1NH/QxrFZUZfz2WfKq6WwH5NBZCJLbHqixKmQ
	 e41mPdBIwrLd8/5f3vbahfBuP7rIcBpKGnoW4Z149CZKje7oihB44qUZCA8mxV3K+HVvI
	 QUpYKwb48PmDvN6MsHcMdyXYoEswyzZlHpcHUN2nCbflt15nPPtDvi/vQqUVbZwlTDuWa
	 KVJkIh9q8EmeEBmefviQISxPUKzWJDADm5Q4UDqHk+1wAKbZW11R5lWGY/+6yO9D/X/Cn
	 E8KEDRpsQXe4RqWY6clqwKauIOqV+BOmqH0RGSe1rqDNpF1q/AowyxpUrbudqICSbRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798245117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=WJ6k60UA9OCPHWDWIXwqrD6X1eZCBhCDLmXecU+s8Gc=;
	b=c8JDGOxUgrKQymHpiTH9DoX+vvN2NL7/Yg9J+SGnSiqhXi9o2dc6Ct7oUCnsIL7a6Cdo
	 j08MzrBan3/g34HyYq3xyOguMaFa4gMF5m0LDw4XX/gzVPJYmJzBECQaE7ae7UYTJNj2y
	 bIWA9MAXnr9F5vuBWSZSyUVwTvZzp3RRCDu5Uocc31P0Q8yV+z6YdIXXepWyP+TNLQAvm
	 kwSm83eCuc+xxIKk/wyswXZNV2Hy7oSIE3/WDBI6VY4DQiZ9g/N7uq+zc2bcT3cdbPYfF
	 x+R4HF4PZnhWXGByGAdF+gEcooexuZTo2MDRZm8p6eKSShnfXCRne22RJL8MPxXug3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798245117;
	bh=WJ6k60UA9OCPHWDWIXwqrD6X1eZCBhCDLmXecU+s8Gc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LlprOWE7YqdRWhMZWmtrwszGMUsW3/7mgPIIl3ezmt0IV5f94sgD6/Vi8IUBFZT4i
	 pmZsuy/zG7uJqjxsWTgfqSC0cHUnFO1bZcDEulak5Odb1LzbzZ+XimteXLZjWZdP9+
	 Acc1lqbJxc07VD7ZHDmAsrybz3aCV6nThr+yrZaBh8xMZQCpwmseUy5q9T05OSXKY8
	 xKhMDSNiawK5WEmfBeQVB0mIsvOOAjFMiNR0JHz34/lxMR+smDKzAYZW9DrpjXEt/q
	 o/1q1F+XZbr9vOkNL1vInxV7dcnkbNCKHId78/6EWw4l6QpuyjZxaG+EGKNTpK9iYG
	 IOwfFWUkEQUQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4D4E6064D;
	Sat, 26 Dec 2026 00:31:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 90AFD345
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7672D4009D
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 37Izcq4_2Trh for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 00:31:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BBDCE40042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pxAAnJBo
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BBDCE40042
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:51 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-722d0f567c5so2110066eaf.3
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798245110; x=1798849910;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WJ6k60UA9OCPHWDWIXwqrD6X1eZCBhCDLmXecU+s8Gc=;
 b=pxAAnJBoQv7NDajBw45fFdPVQK8t3Dno1+YqTs8eXv6lF4YfQ8wnBO9aMDWnAIQVYf
 9jM0Z4fVzXi5VK6o9q+4k//zKKcYePU2Q8aZ1uXba3ahmlj+ibTz671T1tQSMe7XSTiE
 ENOMMGY84YSS3FMY0QvS6+z19YeTv8yTQRtPMuO3MlZBqFOOWmNz7VZzRbluIJi5Hpt2
 oGEL2Xb7dQrF6BxNF/KqTLGXfonh+Pfsr+Kuy6iCMcNwXScFKTdWqQ91ZFLdVo0dtz9x
 BA1lustukNyT3iPU+Q8oEDHWQKaNruDggGR9q4/zwymhzIcrV69eSTohLEurF5eDWnbo
 n/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798245110; x=1798849910;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WJ6k60UA9OCPHWDWIXwqrD6X1eZCBhCDLmXecU+s8Gc=;
 b=P0q0j/UlbUJROCYMVKux28fV29ivWRQ9eEkAm0C5oy7/QQTIo+rAzS7ZAZmweskUb3
 hs8rqVuvGkeVgVSLk/yStMTWLz3IVM7m3BPdy2kYDTV8nm1yobcTJdR29J306z6RB3Ww
 4L50+JIBQIQLO2fsxCiyCUaaAMMLYXQy9PUZQdVqHFqyT4BzfGj66tB/Cg7XNXISRlk2
 6/kUKJ34V7DRfj+fFQ0WMAWrHXCjbSShwUnuP+TnUHWka5gaxmonp0vgkjrA/Rig6F9G
 KRYcEzBHZpqmM5nYS52vJLmm+6MESXt3qMQNux32tD4bTtFie2E0nMSlohDj22ITGskN
 7Eew==
X-Gm-Message-State: AB4q+uGbazM3PKCo5P61+f2lgQemPc653qYrygs0oEu8tt7+6IoacQCb
 6ikbY4YFc+TtcqFZj3Szw9/eADR9faqamZT8S8Jw5TSpvSd4RYpe3ug9dNMFUg==
X-Gm-Gg: AZFdTZdYwpULcnSmj35qrFHy/J+/Gc/7vn80dtF9+xw007yXGmzSJY88XSSpxM5syUz
 0r44BTcaFVrc+2a+ppgif72GTBNS30wI+cGCFPOD8V7WlB3zYL077yJbulvFZDK13l2IgjlW1tg
 /NuDsz3w/OU9ldqDFTGm3Etd4/oBOrnLdM49eTCL/Zb3SnWFOhgPHukKOv1HXOJnogTuRMs5oUY
 LMoobaF2v36JyFcfT/2X4NoOjfG8jmq+oz/e2N+e1Ps2JKGIEbXW5Q+vumPMIEHGYSDUAqRB+i0
 tR/LmfcAW8gd4rSEJUFmuTs3W7qjyprfLsBS4AwNmkTC1TYhk7Nk2yfxBZ5ZUHg6dNR8n6EJQiY
 zqxqwRGqm5ml6zQ5kfDJPHXf/VN1RFeT0SzR8aueOlN7ltHjn6ivOMwxdhgMXUb6GrKTKb0lh/5
 CPlDlaRZDqqdPKCwfZyrw5folvpqy/I4exJM3eFk5KBROCuTkg4JADTfiUEl7SX7bRZD4ZuMDn7
 FPukWo2Wt9FcXaojl/Hi9PVDykJRj/z8BSa6iNjVFCqayQzRdcFOWHE44vbojzWE8tlGElfpZOz
 zZ0qL9BwIt1k/JlJevEON3qEoxTabmF5KqKvkp5EDziO7v3xUPsA1lV59AePKORZkvdjOfMos8G
 Sw8U6rdsOVrC2hsG9TCNj4vqVcTwDSUwZaDb13xP27jXUuiwF79Jdi18wOPW9dsqmBwHEwYuWV9
 5uA23rMRLnLRcF/H9ZEW5U62ROxl5fHpipjDsaw1Gk0OW3mkt8U4F6UkmlCI+30H6TpB8+CdrUd
 et2
X-Received: by 2002:a4a:ee0a:0:b0:71c:8173:62a2 with SMTP id
 006d021491bc7-73abcd629camr9181781eaf.1.1798245110600; 
 Fri, 25 Dec 2026 16:31:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm15711805eaf.2.2026.12.25.16.31.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 16:31:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 25 Dec 2026 17:31:39 -0700
Subject: [PATCH 4/5] net: lwip: record Ethernet, BOOTP and TFTP bootstage
 timings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-submit-lwip-boot-progress-v1-v1-4-3dc5360e24a4@gmail.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the legacy bootstage IDs and names so boot time reports cover the
same operations with either network stack.

Mark Ethernet startup only when starting the device. Time BOOTP and
DHCP address acquisition up to the handoff to any file transfer. As
with the legacy stack, bracket the explicit tftpboot command, not a
TFTP download performed as part of another command.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 net/lwip/dhcp.c     |  3 +++
 net/lwip/net-lwip.c |  1 +
 net/lwip/tftp.c     | 10 +++++++---
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/net/lwip/dhcp.c b/net/lwip/dhcp.c
index b2ae23e15f3..008dfbb21e4 100644
--- a/net/lwip/dhcp.c
+++ b/net/lwip/dhcp.c
@@ -995,6 +995,7 @@ static int bootp_run(int argc, char *const argv[], bool bootp,
 			options->efi->proxy_len = 0;
 		}
 		ret = CMD_RET_FAILURE;
+		bootstage_mark_name(BOOTSTAGE_ID_BOOTP_START, "bootp_start");
 		if (IS_ENABLED(CONFIG_CMD_BOOTP) && bootp)
 			ret = bootp_loop(&net, !!filename, options);
 		if (IS_ENABLED(CONFIG_CMD_DHCP) && !bootp)
@@ -1004,6 +1005,8 @@ static int bootp_run(int argc, char *const argv[], bool bootp,
 			dhcp_retire(&net);
 		acquisition_timeout = ret == -ETIMEDOUT;
 		if (!ret) {
+			bootstage_mark_name(BOOTSTAGE_ID_BOOTP_STOP,
+					    "bootp_stop");
 			autoload = env_get("autoload");
 			if (!download_only && ((autoload && !strcmp(autoload, "NFS")) ||
 					       env_get_yesno("autoload") == 0))
diff --git a/net/lwip/net-lwip.c b/net/lwip/net-lwip.c
index ee3ede52af0..aa3f8ad5da3 100644
--- a/net/lwip/net-lwip.c
+++ b/net/lwip/net-lwip.c
@@ -393,6 +393,7 @@ static int net_lwip_eth_start(void)
 {
 	int ret;
 
+	bootstage_mark_name(BOOTSTAGE_ID_ETH_START, "eth_start");
 	net_init();
 	eth_halt();
 	eth_set_current();
diff --git a/net/lwip/tftp.c b/net/lwip/tftp.c
index db9b6908228..5257d0f2b55 100644
--- a/net/lwip/tftp.c
+++ b/net/lwip/tftp.c
@@ -921,12 +921,16 @@ int do_tftpb(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	int ret;
 
+	bootstage_mark_name(BOOTSTAGE_KERNELREAD_START, "tftp_start");
 	ret = do_tftp(argc, argv, TFTP_DOWNLOAD, NULL);
 	if (ret == CMD_RET_USAGE)
-		return net_lwip_boot_usage();
+		ret = net_lwip_boot_usage();
+	else
+		ret = net_lwip_boot_finish(cmdtp, argv[0], ret,
+					   net_boot_file_size != 0);
+	bootstage_mark_name(BOOTSTAGE_KERNELREAD_STOP, "tftp_done");
 
-	return net_lwip_boot_finish(cmdtp, argv[0], ret,
-				    net_boot_file_size != 0);
+	return ret;
 }
 
 int do_tftpput(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])

-- 
2.53.0

