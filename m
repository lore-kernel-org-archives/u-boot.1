Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D896606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ISAGQbvB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n++uqrHq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4610440AD0;
	Sat, 26 Dec 2026 00:31:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yq58-Na6ftdh; Sat, 26 Dec 2026 00:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 867E940AB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798245111;
	b=bayr0AaXXZQhmYfMFYtAZvJx3wiIwVAyEKN1dbZbDQi9wnkJ1zAVqrvp7vIkqCOoN6r3
	 r+ENaQxqk0OfEeBe7hOvhtLwqE6LrPTqSEQCMdjIuYvMPZ5ASVGhdZ6ShdW0k5pv7eX0g
	 +Hz29fHgt+XJapaAE+Zr/Cju/SewVRdch+gfEgGpN2y/if7CGWMYwFvKuE8reLlZJQivb
	 N5Ftb+yGTAP4u3dZlvkL3xGbSoetctZDPopIQtsEGfb/eQeCgtqZJmBa+Qhh45g+6OoOy
	 iVkFvIjJgNp+9iPng6/rOlOl2uxw43CB/pAQmt2FLWwjdaI1vPxixXy7gKZWWVsBPmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798245111;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=t+Leey7RDV097UOE+dhuFEV/hss9D0fiGrc3yA+jC2g=;
	b=heo+Mkhkl3SF8e+Z7kvXt6wPtpIzcQvYeN0UjM54t4KW9zyPOAIIAby2aL8HJz892H9Y
	 25MOJs0R68s/nnKkqgHfju6/Bc4+fE/axTwCqbwdyrTsXR6vI9JtFlUOuW/EGluKW2KLy
	 nM984OgevCMRyYn9IbuPZt37th9UdQDxbRx7N9rWdtMn6TN6YdVRdN32r3+f9HDpiBNIy
	 EaWgmX4uduucsNYccVEsCEn4/2L7oqZwQz8m1e+P75Og0pkCnElhe0VW61XKuUCSmyW0Y
	 5LgdrbIYwpJmkI2aZSRw5iH7r8VKJq2SuNFlJfepLS2NOjXgawzlAf2nyVItcy9wFxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n++uqrHq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798245111;
	bh=t+Leey7RDV097UOE+dhuFEV/hss9D0fiGrc3yA+jC2g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ISAGQbvB/FQtZFTAuwlgN+kGWElOmGDMQ8OFKtRuXe5v4CzmuEn37h61B93idnuhA
	 NIzWVhYZ07HH84bqG+dD+c2neWuoWpqiB+5sfB4+Z1ZDQWYopu1VBo1vyQ1zFDZSWH
	 6O6lFYbDbazESZKnPlICYwlGjlmEtimB60yt/qBZ+Ro8AZlNZ9n31+n/OHrBL55PSn
	 XWlEGoMKSmuvR13IGum3E2oaYZemNjRQie2eQz1rvgFj2438q7mPhi9Cu4ia0ntyr3
	 4RbcgzxzH6uAsFKHERGP2Knvpz5kjfikwyP5i30bWD0tXkkVm/gvkAUFoAbafFeQCf
	 7Y8tRHUGhgFng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 867E940AB8;
	Sat, 26 Dec 2026 00:31:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B25A266
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8CA9240AB8
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7n3YqpbqKqdT for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 00:31:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AD05D40AB5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=n++uqrHq
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AD05D40AB5
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:48 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-6b8e2d8df4fso2195817eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798245107; x=1798849907;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t+Leey7RDV097UOE+dhuFEV/hss9D0fiGrc3yA+jC2g=;
 b=n++uqrHqQffW/bN+ufE8bxsm3BuaVL+Y3OTrHMPgtJUakVkZIrxXIFGjLzH9ZF26H/
 WpKfSAWpLjNkaE7Q517lQj1wIQ5BtlNdli8JoasSKIvBAeaUCXh6MBPaX6yqWqvzlJik
 dcwJ4scpgn74rCaoH4simuudrogePokMFchp9F8LXdvd8Bjk6ZU8juxtXX9tdEeB3fJY
 pePaHrozH2rsMkMah2z6Zr8oYTzB1XbG0k9jlL0qAn1wrfFPo4VLxwoHAkRHeEXTC97z
 SsZxHdTdhh5LC/eSxLMtD2Cwj8obOgTlZTSUGwYCz3qSIPzBnFdXXw/eUOFXyLEz9Zjr
 CVdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798245107; x=1798849907;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t+Leey7RDV097UOE+dhuFEV/hss9D0fiGrc3yA+jC2g=;
 b=RK4HwSbrcRB+oQ/iAMMGrbdReJDtqhYglRkW55pSX7+j+ogRgr+zkmNOTZp1u6cnNF
 wrEGVDW/sZbEADOYW4jEc1GFIe+fbnygFznx4f4w3UaaQwM8tKRfgSjn9wMQWyFvHODR
 1uQF/lZYxbrpO4mbcjBcw6dYgRV5YNfiIGVOKtCdRr1WKlsIRE1s7rSxFxj7bJaXM8ix
 7JVWH751tHfC+tzmenKzOfaeO8Tsxss/LLUG034YRqTt7j6U0PAqRj0opdWx3WN/Z5h0
 Sf+Kg0yI2Pho80eI5eegwnB2xJAJVfbd97h1VGz3zNaT8fvfq3bWbpyKv+wbQ/oln1WV
 U38Q==
X-Gm-Message-State: AB4q+uGzSLpcvY5vxuXWeRsDpOomCl/4eKnTdkB1KPK1hDYqLanW7Xwm
 Lc5CMxh4Zt7KR3LGf6JZLMY5MhtLPha++Z+jyef4ntjvjZkQOQHwvd3G
X-Gm-Gg: AZFdTZdomHdWbfeh7Am80flU/WNwdCOSqNBFPmODoQWCWH2PcUk5kEdfgrRfoU94HkK
 ppoeLzPLtB1t9AtkXxyD4JKM6hJqaRIDH1z21h7FhZaEc2iONXdZAJ7K/SymvPMUQ8ARO95kY7c
 +4nEUQKmJXSTgAO+MC7NKrS4SAMX4jL9HU6wLgFtRh0leuOYv/86jg9WO/ugRcMjdrgBJj/TjKg
 3PsxOvumPlkbZgde/Ar16OCOiscRNUnqYmzfrtJcz64IKBLNyxUMqj/aF7fy+6+JKEFa78oyL3f
 UUzRQKxprdQSWqRvihDG2abMjHhEK5MQ+pt6mB3493XGEE3R/rS8QfjCn3ymSOdM2aSquc2ugEo
 NC5mmhcOfT/fU2oAFGoCwltzqXkXNS655VtrJpiFf8gJjkMXCutvqkojKBM14DTcFIE1hBPDk24
 DiuqgWIo9ZgO33jd2EfhvdpgBlpxgTvUQesIUP1amO1a+3BxE4HZXyHqqXD5A9GmmOWzTCWyJX9
 PlwyiOuMg53Nz4OUN/EDItg4Npx7462GjVI4HdsF7vgPYDQuvpcfkevgXQ7n5M8o+KH9JvnAJIB
 4qYhWwNDgv1ycPgBObD6E9BiPnlnWACdnqaGOH9rtcpfd97YSU2LngPHoTPs6bx7fYt5iqgi0U7
 5YUTCRERvpEv5jLbXcJim8dH/oPc9QCiTmQIIITBeEhCPrGDJqc04GD2PVwx4ZTjgMmu5KMHtd7
 ycWP6YpA1DSp/sTXCOsUbNcQ08r6s2U28a/fvjsIXTJIYgvTuSH31tHHTdBYTsEkRUDGw0ZmXp0
 12A
X-Received: by 2002:a05:6820:1516:b0:73c:4ac4:7ef3 with SMTP id
 006d021491bc7-73c4ac48062mr9720321eaf.61.1798245107395; 
 Fri, 25 Dec 2026 16:31:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm15711805eaf.2.2026.12.25.16.31.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 16:31:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 25 Dec 2026 17:31:36 -0700
Subject: [PATCH 1/5] net: share bootstage reporting around network
 autostart
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-submit-lwip-boot-progress-v1-v1-1-3dc5360e24a4@gmail.com>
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

Move the last part of netboot_common() to a helper that both network
stacks can use after a successful transfer. Pass whether this command
loaded an image, since an address-only request can succeed without
replacing the previous download.

Keep the no-file notification separate from the command status. Boards
can use it to tell that no image was loaded even though the command
succeeded.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 cmd/net-common.c     | 21 +++++++++++++++++++++
 cmd/net.c            | 16 +---------------
 include/net-common.h | 10 ++++++++++
 3 files changed, 32 insertions(+), 15 deletions(-)

diff --git a/cmd/net-common.c b/cmd/net-common.c
index 6f33d15d695..7912fb44b66 100644
--- a/cmd/net-common.c
+++ b/cmd/net-common.c
@@ -4,6 +4,7 @@
  * Wolfgang Denk, DENX Software Engineering, wd@denx.de.
  */
 
+#include <bootstage.h>
 #include <command.h>
 #include <dm/device.h>
 #include <dm/uclass.h>
@@ -11,6 +12,26 @@
 #include <linux/compat.h>
 #include <linux/ethtool.h>
 
+int netboot_autostart(struct cmd_tbl *cmdtp, const char *cmd, bool loaded)
+{
+	int ret;
+
+	/* A successful command may have obtained only an address. */
+	if (!loaded) {
+		bootstage_error(BOOTSTAGE_ID_NET_LOADED);
+		return CMD_RET_SUCCESS;
+	}
+
+	bootstage_mark(BOOTSTAGE_ID_NET_LOADED);
+	ret = bootm_maybe_autostart(cmdtp, cmd);
+	if (ret)
+		bootstage_error(BOOTSTAGE_ID_NET_DONE_ERR);
+	else
+		bootstage_mark(BOOTSTAGE_ID_NET_DONE);
+
+	return ret;
+}
+
 static int do_net_list(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
 	const struct udevice *current = eth_get_dev();
diff --git a/cmd/net.c b/cmd/net.c
index 0f0b2386d87..2681dc135af 100644
--- a/cmd/net.c
+++ b/cmd/net.c
@@ -407,21 +407,7 @@ static int netboot_common(enum proto_t proto, struct cmd_tbl *cmdtp, int argc,
 	/* net_loop ok, update environment */
 	netboot_update_env();
 
-	/* done if no file was loaded (no errors though) */
-	if (size == 0) {
-		bootstage_error(BOOTSTAGE_ID_NET_LOADED);
-		return CMD_RET_SUCCESS;
-	}
-
-	bootstage_mark(BOOTSTAGE_ID_NET_LOADED);
-
-	rcode = bootm_maybe_autostart(cmdtp, argv[0]);
-
-	if (rcode == CMD_RET_SUCCESS)
-		bootstage_mark(BOOTSTAGE_ID_NET_DONE);
-	else
-		bootstage_error(BOOTSTAGE_ID_NET_DONE_ERR);
-	return rcode;
+	return netboot_autostart(cmdtp, argv[0], size != 0);
 }
 
 #if defined(CONFIG_CMD_PING)
diff --git a/include/net-common.h b/include/net-common.h
index 684c1c01ddc..010ced2f088 100644
--- a/include/net-common.h
+++ b/include/net-common.h
@@ -500,6 +500,16 @@ int net_start_again(void);
 enum proto_t;
 int net_loop(enum proto_t protocol);
 
+/**
+ * netboot_autostart() - Report the result of a successful network command
+ *
+ * @cmdtp: Command table entry
+ * @cmd: Name to pass to bootm
+ * @loaded: This command loaded a non-empty image into memory
+ * Return: The automatic boot result, or success if there is nothing to boot
+ */
+int netboot_autostart(struct cmd_tbl *cmdtp, const char *cmd, bool loaded);
+
 /**
  * dhcp_run() - Run DHCP on the current ethernet device
  *

-- 
2.53.0

