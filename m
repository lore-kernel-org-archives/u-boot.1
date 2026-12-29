Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF29606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PVVEEV2J;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DqFVUO72
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CF2F40623;
	Tue, 29 Dec 2026 22:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p9GYlaXX2tAA; Tue, 29 Dec 2026 22:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BCCD34063E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583993;
	b=fIAjXsAlROMJNMZKz3sIMeLyipI6FEBsrxN9A6GksI2DLVFCxw7WEk/+IBDCSj3MtWLB
	 LUx39HhDCWUy8Yr+9aNfRbSf9FaSFkPiK4bhYKenbHksBpA6WQAMowoNUf2OSsRfmEX0L
	 2ulJbO1nPjzp39uAbf2KaxlUajEf9ny1ASByg7iQb8zHNzoJJcmGiBseKuaFHBKPYErez
	 d6QqzC/dBPJwXsHnbP47ZbIWIIktUI1F7ySsjNgvJ6SxLqSmox+9scQ5STppFeQKrHVKc
	 ClPG21ZDFFZeSVYkLKBDhkOJ7OuNkbo1Q6xzXx1TSRgTXF1vlOuv4ciqwdMfzMqhIVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=21b2UmzupZaftvp5k28rNfqU4oP54tRkbZjsCCtWBQ0=;
	b=pUNUgiCDb6KruGUuRVhnWmpVXwX0O2XdvEgstNphgXMeVQiylL0pIphr8oE/tcRbQfQb
	 QyNZ6oMa+FvLHFfReMJzlq5qvukiMvHBiIGa2JG2prwlZwNGTNkPxEPT2S1IcqCvIEfhv
	 R8jVWAKujPlMYXt+0kPktvlyujMifmnFLLFg4didrhNzEYnECnYFTlOKd8c8x49rPeR+/
	 yYMIUsas51+x4x4hQVGr2Bd3J7tD10QFoonM/YjAk1DmN3FL/ra04hMAg8ZbH9HrbarcC
	 6GyWBfIhnIUD3xEQ0wAYev1z+pTFMjwpWKcnsHSY5DmK35QNF/4GxX/5gsPj3gVdw5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583993;
	bh=21b2UmzupZaftvp5k28rNfqU4oP54tRkbZjsCCtWBQ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PVVEEV2JLQjX3YBjVnTqZXli540Ioot2h3k3Ec+ISyxVfCCIewKPZ975uxHCBiBOW
	 EJTZ7n6/bh4d5Hk5i76j7v7OG+EdmZOCR265i5O2Hw9BiyplsUH/zaI+8zyMKBpEKj
	 e0LvAr5n4dzaT0BrAqVKyWqqTja5YuV5VVwRJL8vOIMC+9SsKGzfi5owX0wHxPXOtQ
	 A43YrCBPea6w7vMjxNTXimsvYae/uoQIwAwJzSzgugPUD0pW60sH5BS0l5JG+ri9t9
	 YI36o9Dm19MFnSzuMQQyddNQgvFx4aML5WmQwpjz7/tn/HP5ZPX2VqNUzEBXV89tUa
	 P9JdEPMCEnRGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCCD34063E;
	Tue, 29 Dec 2026 22:39:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FA5C91C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 214D6606F4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v6yXNF5Gy3BN for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 39641606D0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=DqFVUO72
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com
 [IPv6:2607:f8b0:4864:20::534])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 39641606D0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:46 +0000 (UTC)
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-ce41378f809so5083426a12.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583986; x=1799188786;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=21b2UmzupZaftvp5k28rNfqU4oP54tRkbZjsCCtWBQ0=;
 b=DqFVUO72Db95zK7Ilcnk0vJLCl/fJyd00Hfk5BcQe6mk3W5hVt/Iuxm/6I11IkuOmU
 WJg3AKlJxFC+AmpiToZ92VDujMkp87Yo0rEV+zOn7CrWBZ1exn8Bt52HXvZqNkxWZlGF
 QQdN+DQUd3Zxinj+jt1L/QTBVq1eBzf02SVZT2Vi8/qgkF4kaMZj72OfZni1hnI+22wT
 Hh43haU34qxY95dxPcyvUyIMzY9fDq4gXXHp7V36qHjAKDvFAyGlBHgS0VclzsXuY8FQ
 W3y/464qxxo/66WGER/yywKh8lfZv1hme8kd1KHgkp/wQNJpD1wMMXe5NxJxhx7PAHSW
 E77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583986; x=1799188786;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=21b2UmzupZaftvp5k28rNfqU4oP54tRkbZjsCCtWBQ0=;
 b=H5n7NeVrb6st1+6vm7u+DBBnnv5USM7PBt0RXqS/fcH3FcWlWZbYLZptAFduMsggy7
 nZCLcJlt9DCnYclG3JGl9/JH7i0UYJmfNERkSJUE7sRXskgQDagSRtStVmkCUw+7NpV6
 iScBK4BSjpdUa2KWekFhFWFuVxvm2HHQp7MA2yMu10oYybZmpsrhcpmf9CK3SxUjkdY2
 No6BC/wnHdRBYgkFZCB14ZgiXVhg6OfgHqPsSLxDsuJgMqRBOa5WzrDwBwuPC3X8lXL4
 b5mUZDLN3dnIXPVH/KhuJLthgSS03eyT17fCt0bc7DCfVAfXB8fjimi7bO+qNSXSLs4y
 8OQA==
X-Gm-Message-State: AB4q+uG6IXRm4juSN03hDgknzuk5shnAtBmaPFuH0e77xUbgCym3yOmo
 F3muhPdxX12PLgAY51qbpba7JN6DFWN/oorUJUiaioIWHfNh0g9itMHvp+/T+PxrShk=
X-Gm-Gg: AZFdTZdws4LNFqtUJ+Uoe2h6+uzwKc7ObX7+mXnpvYaZcriJGb3anqF/4Sivmn5IHnM
 Joph5orFt7YVvAi0rPZzhlCkAa7b9LgjY/U45LveAfUnDKNLVXy3HD/ASxpJGfPdS6hif4Q7BlX
 p0vY8n0txF/1bO0jryOrSkSE1oad0JgUNEXFvcr14sLu4wiQSM3H1mUFnKb20E6txhqjOabgymG
 nvG3QjZEQZwEjsQXUnWtHCRtDlGbqeIz46s9OP5xsilMu/xCEdagVAKUMkz+2WFsaEF2evfmuxd
 In5BXZiTIkcpDYO1xvMfDh0nUI6VpRZoFfOxml8mexlDlvYQ2hB+1Ow2bJYicSwyHJdOAgCu85B
 TIgjvyrlwPcIg1vJSS0K94q9aLk+D/OCMGS+vcuDL1XE9i8CFxovo31RurJaxq6wFaeqp0oWDY0
 MyfjzUyRzfTqluOQHhOQW9vnim/DS3bXBmzqbmwyj0H8ojmHpVXO79Ah72ZZBwOJQW8VrmEMIny
 OS+74AshAxRTDQray+r91X56qxV1i18SZIcBo4u3o2YxTSrQusTFAIf/VEO8YTBpVmcQcc9T5+n
 BhHCVvIqu9dRp6hVqw7gC+CiSDcIc451RAXGIuhmI+63WUN6sxxK2fSMNrqrtSrUavKpTn2tpE8
 mrSIKLDGDif7wY1w6C0GfekEbNYKXOHJR2/Hyh+YPXKivhJYOSTJs
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id
 98e67ed59e1d1-3bbbbad09b3mr19931817a91.62.1798583986044; 
 Tue, 29 Dec 2026 14:39:46 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:45 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:36 -0800
Subject: [PATCH RFC next 06/10] bootstd: eth: select the bootdev's own
 device and disable rotation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-6-14ff35b30222@wkennington.com>
References: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
In-Reply-To: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>, 
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>, 
 Yuxiao Zhang <yuxiaozhang@google.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Peng Fan <peng.fan@nxp.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Denis Mukhin <dmukhin@ford.com>, Alexander Koch <akoch@initse.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.15.2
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every Ethernet device gets its own bootdev, but eth_get_bootflow() does
not tell the network stack which device to use. The bootmeths run
network commands such as dhcp, which act on the current device (ethact)
and, unless ethrotate is "no", rotate to other interfaces when start()
fails or when net_start_again() retries after a timeout. On a
multi-port board each Ethernet bootdev can silently scan another port.

Save ethact and ethrotate in eth_get_bootflow(), select the bootdev's
parent Ethernet device, and set ethrotate to "no" across
bootmeth_read_bootflow(). Always restore ethrotate afterwards, and
restore ethact if reading the bootflow failed.

Add bootdev_test_eth_select in test/boot/bootdev.c verifying device
selection, ethrotate pinning and restoration, and that a failed start()
does not rotate to another Ethernet device.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 net/eth_bootdev.c   |  65 ++++++++++++++++++++++++++++----
 test/boot/bootdev.c | 106 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 164 insertions(+), 7 deletions(-)

diff --git a/net/eth_bootdev.c b/net/eth_bootdev.c
index b0fca6e8313..5d567266416 100644
--- a/net/eth_bootdev.c
+++ b/net/eth_bootdev.c
@@ -13,15 +13,31 @@
 #include <command.h>
 #include <bootmeth.h>
 #include <dm.h>
+#include <env.h>
 #include <extlinux.h>
 #include <init.h>
 #include <log.h>
+#include <malloc.h>
 #include <net.h>
 #include <test/test.h>
 
+static int eth_save_env(const char *name, char **savedp)
+{
+	const char *val = env_get(name);
+
+	*savedp = NULL;
+	if (!val)
+		return 0;
+	*savedp = strdup(val);
+
+	return *savedp ? 0 : -ENOMEM;
+}
+
 static int eth_get_bootflow(struct udevice *dev, struct bootflow_iter *iter,
 			    struct bootflow *bflow)
 {
+	struct udevice *media = dev_get_parent(dev);
+	char *saved_ethact = NULL, *saved_ethrotate = NULL;
 	char name[60];
 	int ret;
 
@@ -34,25 +50,60 @@ static int eth_get_bootflow(struct udevice *dev, struct bootflow_iter *iter,
 	if (ret)
 		return log_msg_ret("check", ret);
 
-	/*
-	 * Like extlinux boot, this assumes there is only one Ethernet device.
-	 * In this case, that means that @eth is ignored
-	 */
-
 	snprintf(name, sizeof(name), "%s.%d", dev->name, iter->part);
 	bflow->name = strdup(name);
 	if (!bflow->name)
 		return log_msg_ret("name", -ENOMEM);
 
+	/*
+	 * The bootmeths use network commands, which act on the current
+	 * Ethernet device and may rotate to another interface if start() or
+	 * a transfer fails. Pin this bootdev's parent device and disable
+	 * rotation for the duration of read_bootflow().
+	 */
+	ret = eth_save_env("ethact", &saved_ethact);
+	if (ret)
+		return log_msg_ret("sact", ret);
+	ret = eth_save_env("ethrotate", &saved_ethrotate);
+	if (ret) {
+		free(saved_ethact);
+		return log_msg_ret("srot", ret);
+	}
+
+	eth_set_dev(media);
+	if (eth_get_dev() != media) {
+		ret = log_msg_ret("dev", -ENODEV);
+		goto out;
+	}
+	ret = env_set("ethact", media->name);
+	if (ret) {
+		ret = log_msg_ret("act", ret);
+		goto out;
+	}
+	ret = env_set("ethrotate", "no");
+	if (ret) {
+		ret = log_msg_ret("rot", ret);
+		goto out;
+	}
+
 	/* See distro_pxe_read_bootflow() for the standard impl of this */
 	log_debug("dhcp complete - reading bootflow with method '%s'\n",
 		  bflow->method->name);
 	ret = bootmeth_read_bootflow(bflow->method, bflow);
 	log_debug("reading bootflow returned %d\n", ret);
 	if (ret)
-		return log_msg_ret("method", ret);
+		ret = log_msg_ret("method", ret);
+
+out:
+	env_set("ethrotate", saved_ethrotate);
+	free(saved_ethrotate);
+	if (ret) {
+		env_set("ethact", saved_ethact);
+		eth_set_current();
+	}
+	free(saved_ethact);
 
-	return 0;
+	return ret;
 }
 
 static int eth_bootdev_bind(struct udevice *dev)
diff --git a/test/boot/bootdev.c b/test/boot/bootdev.c
index a323b403166..f1c1f61bead 100644
--- a/test/boot/bootdev.c
+++ b/test/boot/bootdev.c
@@ -10,9 +10,13 @@
 #include <dm.h>
 #include <bootdev.h>
 #include <bootflow.h>
+#include <dm/lists.h>
 #include <env.h>
+#include <malloc.h>
 #include <mapmem.h>
+#include <net.h>
 #include <os.h>
+#include <asm/eth.h>
 #include <test/ut.h>
 #include "bootstd_common.h"
 
@@ -124,6 +128,108 @@ static int bootdev_test_labels(struct unit_test_state *uts)
 }
 BOOTSTD_TEST(bootdev_test_labels, UTF_DM | UTF_SCAN_FDT | UTF_ETH_BOOTDEV);
 
+struct bootdev_eth_pin_ctx {
+	int pinned_starts;
+	bool dev_match;
+	bool act_match;
+};
+
+static int bootdev_eth_pin_start(struct udevice *dev)
+{
+	struct eth_sandbox_priv *priv = dev_get_priv(dev);
+	struct bootdev_eth_pin_ctx *ctx = priv->priv;
+	const char *rot = env_get("ethrotate");
+	const char *act = env_get("ethact");
+
+	/* Only fail and record when bootdev has pinned ethrotate=no */
+	if (!rot || strcmp(rot, "no"))
+		return 0;
+
+	ctx->pinned_starts++;
+	if (eth_get_dev() == dev)
+		ctx->dev_match = true;
+	if (act && !strcmp(act, dev->name))
+		ctx->act_match = true;
+
+	return -EIO;
+}
+
+/* Check that an Ethernet bootdev pins its own device and disables rotation */
+static int bootdev_test_eth_select(struct unit_test_state *uts)
+{
+	const char *old_act = env_get("ethact");
+	const char *old_rot = env_get("ethrotate");
+	const char *old_scr = env_get("boot_script_dhcp");
+	char *saved_act = old_act ? strdup(old_act) : NULL;
+	char *saved_rot = old_rot ? strdup(old_rot) : NULL;
+	char *saved_scr = old_scr ? strdup(old_scr) : NULL;
+	struct bootdev_eth_pin_ctx ctx0 = {}, ctx1 = {};
+	struct udevice *bootstd, *bmeth, *eth0, *eth1;
+
+	ut_assert(!old_act || saved_act);
+	ut_assert(!old_rot || saved_rot);
+	ut_assert(!old_scr || saved_scr);
+	test_set_eth_enable(true);
+	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
+	ut_assertok(device_bind_driver(bootstd, "bootmeth_script", "script",
+				       &bmeth));
+	ut_assertok(env_set("boot_script_dhcp", "boot.scr.uimg"));
+
+	ut_assertok(uclass_get_device(UCLASS_ETH, 0, &eth0));
+	ut_assertok(uclass_get_device(UCLASS_ETH, 1, &eth1));
+	sandbox_eth_set_priv(0, &ctx0);
+	sandbox_eth_set_priv(1, &ctx1);
+	sandbox_eth_set_start_handler(0, bootdev_eth_pin_start);
+	sandbox_eth_set_start_handler(1, bootdev_eth_pin_start);
+
+	/*
+	 * Scanning eth0 with ethact=eth1 and ethrotate=yes must start eth0
+	 * with ethrotate=no, must not rotate to eth1 on failure, and must
+	 * restore both env vars afterwards.
+	 */
+	ut_assertok(env_set("ethact", eth1->name));
+	eth_set_current();
+	ut_assertok(env_set("ethrotate", "yes"));
+	run_command("bootflow scan eth@10002000.bootdev", 0);
+	ut_assert(ctx0.pinned_starts > 0);
+	ut_assert(ctx0.dev_match);
+	ut_assert(ctx0.act_match);
+	ut_asserteq(0, ctx1.pinned_starts);
+	ut_asserteq_str("yes", env_get("ethrotate"));
+	ut_asserteq_str(eth1->name, env_get("ethact"));
+	ut_asserteq_ptr(eth1, eth_get_dev());
+
+	/* Scan eth1 with ethrotate unset and verify ethrotate stays unset */
+	memset(&ctx0, 0, sizeof(ctx0));
+	memset(&ctx1, 0, sizeof(ctx1));
+	ut_assertok(env_set("ethact", eth0->name));
+	eth_set_current();
+	ut_assertok(env_set("ethrotate", NULL));
+	run_command("bootflow scan eth@10003000.bootdev", 0);
+	ut_assert(ctx1.pinned_starts > 0);
+	ut_assert(ctx1.dev_match);
+	ut_assert(ctx1.act_match);
+	ut_asserteq(0, ctx0.pinned_starts);
+	ut_assertnull(env_get("ethrotate"));
+	ut_asserteq_str(eth0->name, env_get("ethact"));
+	ut_asserteq_ptr(eth0, eth_get_dev());
+
+	sandbox_eth_set_start_handler(0, NULL);
+	sandbox_eth_set_start_handler(1, NULL);
+	sandbox_eth_set_priv(0, NULL);
+	sandbox_eth_set_priv(1, NULL);
+	ut_assertok(env_set("boot_script_dhcp", saved_scr));
+	ut_assertok(env_set("ethrotate", saved_rot));
+	ut_assertok(env_set("ethact", saved_act));
+	eth_set_current();
+	free(saved_scr);
+	free(saved_rot);
+	free(saved_act);
+
+	return 0;
+}
+BOOTSTD_TEST(bootdev_test_eth_select, UTF_DM | UTF_SCAN_FDT | UTF_ETH_BOOTDEV);
+
 /* Check bootdev_find_by_any() */
 static int bootdev_test_any(struct unit_test_state *uts)
 {

-- 
2.98.0.rc2.307.g244b56dba8-goog

