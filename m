Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FAF606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MabF75e5;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gXUJC2Bl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4E5E405F6;
	Tue, 29 Dec 2026 22:40:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uZ1uqkyyr58g; Tue, 29 Dec 2026 22:40:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B6D704066F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798584000;
	b=DSI3yXDj551402M3Z1x3V9yxbdrAod6V46Zk0gJzNyNKwF4LQXy6J+JRbFETwwy0G2sp
	 mey09hqnuUcNE+YzmmYzna9ZXQjv+FDInlkTAMaYZ6bV+0weLPA9X3XTSkaloXJrVZPRK
	 5nrj91Yp99hRt5dxaZ26ICpq/3k0TnjJivDGZhmWbrprcd0wFTjK8tkEt6V+kGYdI5gL3
	 QPgwdFKoSDxwJQst39wz7u0c1GxaosJKR/PqyNI7et1BtoM2OPqJEOBWTfn0/75wqy5lb
	 /NQcjEvWAbqqzbzJMu/1/A3q8kjz3pUq3URslS0eHR7d7XnkbY41NrFOj5BQ/sDMJUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798584000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=GT+HfHDeEZFJnpEUKHlB91bQL3QVgsReIpOpkVGV1RE=;
	b=b+BEsYeuX4NzOFNNRZ5wBgV/A+MtrNNDIrqj3FeOKwzYeBsPG22qVSAOPvkUlPYCjJa8
	 eFDjB34Srw1sM5xbWoAop8MQ8bkT5czgvBvNV7Gh1iXM/nRb9pXiyia9fbf5YzhLWIqXX
	 2ciKRTxfOEeZH516CJGBtBCxdadqkQU/x1bcdr0WMQAzV+qyNNFIyxeUYbxKWx+vysRPm
	 z89ne61T4OOl7JX8O9KaT4ctV5c4uz4O1F2Sy2gGhWCOmYZRlWZcH/wQT4GRTwDKbAzMJ
	 Z4rqW1PIBwjbDpm960UIQiKQMN5Y+2LTkj3hX0l6M8v7uNqZzUHCCxNM+nxnByUdxNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gXUJC2Bl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798584000;
	bh=GT+HfHDeEZFJnpEUKHlB91bQL3QVgsReIpOpkVGV1RE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MabF75e5R0CfmGrLNklsOU1536qhqAmNkIRydH1iVnZZVrEj7zVDCi5wHQpjewAGn
	 VYzYPnU4egL+/29UJ1QsqKf/I24nhEHFUW7nWYPHL4r32nHQQox9G0HiR93Oa/0+RJ
	 0O/Uf62sG5I/BJCxTwgjAXMWxQ/XvJaTQxuBCoMCKuHmEPFxFvNQ97TSpG8ulOGmbM
	 borz8tXoVBis1oZmAkX8z3Phhe/LFfdFntRYp3tUFSu6LaIB6kmAeCZfEMtxzirqqy
	 Opc+roylxagvTIHfUj6xjsgxmnZqTvHx7zpnN+pZdKTZYlii6e/10QTuJHjTR4y2nE
	 O7QqGQzI609GA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6D704066F;
	Tue, 29 Dec 2026 22:40:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EEE379D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DF57C405C0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ieYfVCCVvOej for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B2BC340636
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=gXUJC2Bl
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com
 [IPv6:2607:f8b0:4864:20::102f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B2BC340636
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:52 +0000 (UTC)
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso2745486a91.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583991; x=1799188791;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GT+HfHDeEZFJnpEUKHlB91bQL3QVgsReIpOpkVGV1RE=;
 b=gXUJC2BlCwUEPc73GyMPAyZhrv0ZELevzzGpKXJmtzoFQ1W93DvzUb2CYYg+e/80gd
 /AwaI+h9ABz6VluguA5ILbgIg8tH0Vb9414bLm/82Wni0i/x9trOcR5JkkeY15Pvt9hu
 DOorjHu44wgpgg8iTsJCHs0s8FVlKLkY5q1GC7ka4ET9Kg4FnQYs552qtsK6z4Ho2XrA
 yz2+gUWU80DASzKc6QMRZdDM+wCZF9+MBCMQZp3VZVn8GZHzbbrn6gbSYPqzPNbQ8Hug
 LR88F1BzGJo+o1jh48pJizKSMEI2Ca6ZDtvuWs+c/eJrcifX9qZ6QyYGSkeE2tlR55CM
 t+sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583991; x=1799188791;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GT+HfHDeEZFJnpEUKHlB91bQL3QVgsReIpOpkVGV1RE=;
 b=L60riEf8J0Yjx6hAPjlUmk2orjBdF2GTXgzdqlZESC9UHHY+s+GZ+HPIyWGmToUxwq
 Gg6PYylUCrvZyrGyzLjKAwLE4aQZxD2eC/o0Fnc0z7O7iHCjxXvZMxDtvvLhd9JUlzYh
 M6ZMrWlH3+jHBrAjRBIUxioAae+QXK/zviv6HcHppyiNg8FZ5uOIQBLmKc8OtgQFUDYk
 D01/ymVAUs7a3vX+1982elzvpBw8ttdgIjc54KzuAKnCcgi8JIsRG6rJTY9C9rgdilZY
 hd+AIQPk7eyKNbHyszCfgXbeCTsuIvGSza4ubqDIhEVDJ2Z5hwMiCMcOACT/c9cEQd8o
 4n1A==
X-Gm-Message-State: AB4q+uFWF6nqSCZ8UMzw3R9qOIaCFjtCKmrWmKfvXUyQBcU2nQ9A41uQ
 v5yzNXy+OncqBnbKdy1cmz+FlLB/lgYvc8pojSKXiyc4MKYee4omN6Wir+3FncpEDbI=
X-Gm-Gg: AZFdTZfuDhcTbFml9vZ5mHOWNNBCgf4sL42cYifAYQ8DOEAJI5snV+6Z2ndHq2NGnP/
 PfyxWvV0Hy8E7z/m/7I9vZPnWBbhEbnoqzwYKwzeACP2cNe9Wah7W/cS4PEnr2ZAkL1R8X4E9uI
 SGRi6YV+emrb3lGk8s3np4WLaPOeSbU9QXJLhvX0R8/4JMuWhhpsjnViJyvHarFvNNm93vi9iUt
 Oj6QMdFbTBaKNGF7ZjG/O8zQgOjZ+AgSFmJp0qup+MXod+jVkZjaFmP79b7fNf+M0WSP/NNY/FW
 F7cvWintawwfzFXSAVM/Mkgtvjf9IQEuNBc9aU+2NnnNZIx2ODVB63TXU0KLHTvlZuCpRQM3xpu
 cGegCeGk0anywWue5EE5lU2S5dZPmq1QXXQAjecIXOnt04OJ/hifkPYS7SknpRYW8YKlk8qNcBr
 bCnlGTPOwPeevJL3OOkIWyLhLj2lMe/YVOhp0EvqprORsWktutZChQB27gzpUkK71HQEjFzKhdC
 CN399Dchl345ruAKWqg+MERjml0OTgDLl26Tc/vyXTmvkKuPx8yFtKm1aM0vdQ3jdT9fjm7wb8/
 IQjAl0NnG6FUkclj780e9G5Ufs6Fcqt7ZUGm9D5AX+q0xjlw+++20ihPyx8Zive3KYLHJvbCVGa
 BImdpvA9xF7kG3VJDfrag9tRbXFa/CGE=
X-Received: by 2002:a17:90b:2745:b0:3b0:a970:caad with SMTP id
 98e67ed59e1d1-3bbbb6bc28fmr18731747a91.28.1798583991366; 
 Tue, 29 Dec 2026 14:39:51 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:50 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:39 -0800
Subject: [PATCH RFC next 09/10] bootstd: let a bootdev revisit and clean up
 per-scan state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-9-14ff35b30222@wkennington.com>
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

Standard boot visits each bootdev once. That does not suit a device
which is not ready when its turn comes but will be shortly, such as an
Ethernet port whose link is still coming up. Waiting in place holds up
bootdevs further down the list that are already ready, while moving on
means the slower device is never tried.

Add two minimal hooks to the bootflow iterator:
- A per-bootdev again flag that get_bootflow() can set to be revisited
  after the remaining devices in the same media uclass.
- Optional per-scan priv and cleanup fields on struct bootflow_iter
  invoked by bootflow_iter_uninit(), so per-scan discovery state is
  scoped to the scan (rather than cached in a one-shot hunter) and
  background work is always cleaned up when iteration ends.

Scanning in priority order is unchanged.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 boot/bootflow.c    | 55 ++++++++++++++++++++++++++++++++++++++++++++++++------
 include/bootdev.h  |  6 ++++++
 include/bootflow.h |  9 +++++++++
 3 files changed, 64 insertions(+), 6 deletions(-)

diff --git a/boot/bootflow.c b/boot/bootflow.c
index c5c5d736f9a..ce875c30060 100644
--- a/boot/bootflow.c
+++ b/boot/bootflow.c
@@ -102,6 +102,11 @@ void bootflow_iter_init(struct bootflow_iter *iter, int flags)
 
 void bootflow_iter_uninit(struct bootflow_iter *iter)
 {
+	if (iter->cleanup) {
+		iter->cleanup(iter);
+		iter->cleanup = NULL;
+		iter->priv = NULL;
+	}
 	free(iter->method_order);
 }
 
@@ -147,6 +152,13 @@ static void bootflow_iter_set_dev(struct bootflow_iter *iter,
 	iter->dev = dev;
 	iter->method_flags = method_flags;
 
+	/* the bootdev has to ask again if it is still not ready this time */
+	if (dev) {
+		struct bootdev_uc_plat *dev_ucp = dev_get_uclass_plat(dev);
+
+		dev_ucp->again = false;
+	}
+
 	if (IS_ENABLED(CONFIG_BOOTSTD_FULL)) {
 		/* record the device for later */
 		if (dev && iter->num_devs < iter->max_devs)
@@ -166,23 +178,54 @@ static void bootflow_iter_set_dev(struct bootflow_iter *iter,
 	}
 }
 
+/**
+ * find_in_uclass() - Find a bootdev in a given media uclass
+ *
+ * @dev: First bootdev to check, or NULL if there are none
+ * @id: Media uclass to look for
+ * @again: true to only accept a bootdev which asked to be scanned again
+ * Return: @dev or the first suitable bootdev after it, NULL if none
+ */
+static struct udevice *find_in_uclass(struct udevice *dev, enum uclass_id id,
+				      bool again)
+{
+	for (; dev; uclass_find_next_device(&dev)) {
+		struct bootdev_uc_plat *ucp = dev_get_uclass_plat(dev);
+
+		if (id == device_get_uclass_id(dev->parent) &&
+		    (!again || ucp->again))
+			break;
+	}
+
+	return dev;
+}
+
 /**
  * scan_next_in_uclass() - Scan for the next bootdev in the same media uclass
  *
  * Move through the following bootdevs until we find another in this media
  * uclass, or run out
  *
+ * If we run out, but some of the bootdevs were not ready and asked to be
+ * scanned again, go round again using just those, until none is left.
+ *
+ * @iter: Bootflow iterator being used
  * @devp: On entry, the device to check, on exit the new device, or NULL if
  * there is none
  */
-static void scan_next_in_uclass(struct udevice **devp)
+static void scan_next_in_uclass(struct bootflow_iter *iter,
+				struct udevice **devp)
 {
 	struct udevice *dev = *devp;
 	enum uclass_id cur_id = device_get_uclass_id(dev->parent);
 
-	do {
-		uclass_find_next_device(&dev);
-	} while (dev && cur_id != device_get_uclass_id(dev->parent));
+	uclass_find_next_device(&dev);
+	dev = find_in_uclass(dev, cur_id, iter->again);
+	if (!dev) {
+		uclass_find_first_device(UCLASS_BOOTDEV, &dev);
+		dev = find_in_uclass(dev, cur_id, true);
+		iter->again = dev;
+	}
 
 	*devp = dev;
 }
@@ -410,7 +453,7 @@ static int iter_incr(struct bootflow_iter *iter)
 						 &method_flags);
 		} else if (IS_ENABLED(CONFIG_BOOTSTD_FULL) &&
 			   (iter->flags & BOOTFLOWIF_SINGLE_UCLASS)) {
-			scan_next_in_uclass(&dev);
+			scan_next_in_uclass(iter, &dev);
 			if (!dev) {
 				log_debug("finished uclass %s\n",
 					  dev_get_uclass_name(dev));
@@ -448,7 +491,7 @@ static int iter_incr(struct bootflow_iter *iter)
 				 */
 				if (iter->method_flags &
 				    BOOTFLOW_METHF_SINGLE_UCLASS) {
-					scan_next_in_uclass(&dev);
+					scan_next_in_uclass(iter, &dev);
 					log_debug("looking for next device %s: %s\n",
 						  iter->dev->name,
 						  dev ? dev->name : "<none>");
diff --git a/include/bootdev.h b/include/bootdev.h
index 14f8a98633b..e0aa5590eef 100644
--- a/include/bootdev.h
+++ b/include/bootdev.h
@@ -110,9 +110,15 @@ struct bootdev_hunter {
  * dev_get_uclass_plat(dev)
  *
  * @piro: Priority of this bootdev
+ * @again: Set by the bootdev in its get_bootflow() method when it is not ready
+ *	to be scanned yet, e.g. an Ethernet port which is still waiting for its
+ *	link. When all the bootdevs of a media uclass are being scanned, the
+ *	ones which set this are scanned again after the others. The bootdev
+ *	must stop asking at some point, e.g. after a timeout
  */
 struct bootdev_uc_plat {
 	enum bootdev_prio_t prio;
+	bool again;
 };
 
 /** struct bootdev_ops - Operations for the bootdev uclass */
diff --git a/include/bootflow.h b/include/bootflow.h
index ef9e3746011..6c1b56000f0 100644
--- a/include/bootflow.h
+++ b/include/bootflow.h
@@ -276,6 +276,12 @@ enum {
  * @pending_bootdev: if non-NULL, bootdev which will be used when the global
  * bootmeths are done
  * @pending_method_flags: method flags which will be used with @pending_bootdev
+ * @again: true if the bootdevs of the current media uclass are being scanned
+ *	again, in which case only those which asked for it are used. See
+ *	struct bootdev_uc_plat
+ * @priv: Optional per-scan private state owned by a bootdev driver
+ * @cleanup: Optional callback invoked by bootflow_iter_uninit() to release
+ *	@priv and stop any per-scan background work
  */
 struct bootflow_iter {
 	int flags;
@@ -301,6 +307,9 @@ struct bootflow_iter {
 	uint methods_done;
 	struct udevice *pending_bootdev;
 	int pending_method_flags;
+	bool again;
+	void *priv;
+	void (*cleanup)(struct bootflow_iter *iter);
 };
 
 /**

-- 
2.98.0.rc2.307.g244b56dba8-goog

