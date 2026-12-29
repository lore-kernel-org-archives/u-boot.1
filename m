Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A42606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yXsJmpS/;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=M8JTZt3D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DC09405FB;
	Tue, 29 Dec 2026 22:40:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9nhVGGpB-ams; Tue, 29 Dec 2026 22:40:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 301204059B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798584002;
	b=QySWQp8akeMBCM2ZGSATCNsk2KJZ6xZi5REtwg1QrCcIO/M40tYEjw1w2X14r0Wb7Kwb
	 j8BVkjgIQkhNiLzfD+oNi7vOowHkfCYZue73hNOTBa0pCamAEEHnURv4bSApKbnSdBdMe
	 FPfcuAdLuySzZluhTYJLOp++/GIE3DSktwIsbjEPbSbLVxPg6sYvxMkbMiq6m7rSm8kmi
	 mbUPscAlPcmM4RYYMBjseyha4EZtx44aGiPGWF0o9vnz9vbQd/MF5Qr0TK4TjXdAK6bZM
	 /HkMpiDWlbvYlU7WenSWlLhAzszfQty9R+qecr/AjrmDPXgaYvqYwNFDO36IB7fovcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798584002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zGOPsytqyPFV4dLR5qnMMPWKlfkBeR6pea8H64oVWkI=;
	b=OqE2UEObHcX3FLhQy1OLMwpwbjN4J709DXytF0Ataa7EWoYL4EbWL2OBz2U7R3H+bBIy
	 PpHGvuDpfPBVxQ+tcmy2E5NkSaO7c6qaNZTcGOx13O2OIK1Mj282HQPiOHuz2aROJkwmq
	 PdORU2t349MlT3RXJWhQZo0DrMhoTTDoKXce+pDqQSyxcTdrD7Pcu4jPlynNoqilWPod6
	 U7ksGMzhYOdyXgRDO7JK5Oc2S49sWxxreKk4dACffTp4G0QXOXL7aGo1FG9BJ1qS8AxIK
	 O102ITRyaMH/tcXVcQNoPX9c70EHBivyA4UbP0qoSOi2ly/SQoXMcpUEl8tLHPqdQvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798584002;
	bh=zGOPsytqyPFV4dLR5qnMMPWKlfkBeR6pea8H64oVWkI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yXsJmpS/J3BO5Qc3bQy8oUMxJ3LWhMblXDJoFVDeVI+U5V5uuE+UMQ8UP/DhguinA
	 dnWgba5Qpu9uCwa/JjKZp/Gxqm7WGmnUfwd4JR0Zyulgg7S3fcFHGFJu8W0v3dtoXW
	 /8fPslHXcMSrvWqIFGkwX76DdPoyQpWoThkTQdG4XjJ71FGc7XEjwA9DtGmg0jWa9A
	 OXpgwVkqWL9fsLCDREG1O3FCjwpdnrx2lFdQu7jkINSgYh0E7KEh2wAz4IGqOxbViG
	 JPzfLJ1yD5OcvYU6EMSauWj4cUK6wlfysDjGofcutPGL4wSysPKVtib+Usn+yp+IsY
	 vnPBY+GApeEbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 301204059B;
	Tue, 29 Dec 2026 22:40:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C6553E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 63E5E80882
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2j5MZh9lxl3K for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0B1B380AEA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=M8JTZt3D
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0B1B380AEA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:54 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3bba3c1e0ccso2778138a91.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583994; x=1799188794;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zGOPsytqyPFV4dLR5qnMMPWKlfkBeR6pea8H64oVWkI=;
 b=M8JTZt3DGtwbbtPpIvOApzmow1lsB2f3gBczKNc0KLhOiz2pOCPBhDFTgyXG+QcXz+
 CsC2B9N7rALs71Vf/hBRtuSH2Yqt5Hlw6+MMJR9MHOEfYVpDWEwhVOkhlCzNcE0AjzQX
 fbGGN9wS1ehBPx/yvlDgvKdsyqmWgrkJ69vqf52N1bL+wDRqSQCBktfR8aO0slXTL9Rl
 xNuApXmAYeVZXBvWUyQBmYe6ar4rDEVablpmvg4msSW7u0vsK/38k5IQLVbR3JQzOnfS
 WJx0UV28nbviyQJLv1n6tEx8q++4VhD+kn3hv8eNHCCy6n9lSTtlti0DGB+ZOr39JuV6
 g57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583994; x=1799188794;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zGOPsytqyPFV4dLR5qnMMPWKlfkBeR6pea8H64oVWkI=;
 b=F2UAQN0uqNyld18tkpuoYkaUr1Y0YLEliSGoECaS2441KUmRqmM+c/Q40rkj/ZdCOG
 hyvyBbN6CfWca0krWiijjslXGMaEESI9xvIn2sl8YGtCrBAEiW3fk7YmJfwK3CHxPHak
 3XSlBlv0Lz0zVkC+0OcQszx2RRJkfvgjy5FQv4J76bitfN8jrBzeHjyKOH7l+zGSuiO6
 2CFVFHFFpr+iNYLYgS4Vn/WIOXcjtMRauU+/sQ2izX2UptLQwiI+ZMhyNCQDAc3BUKVw
 fYVfBgMccxEn8HNQYC4RZNueyBbrzRRfA/YxQhz1I/r2Wr6Ix3CN9xHOSdRa5FVss0hO
 74YQ==
X-Gm-Message-State: AB4q+uFrGPoeUzazFKTyGQ1082l0w9UDwfXDA2/URgfZNXU1/J49TTSy
 Bgo3YRJjb4xsj6upTeW4JWBriDxcwaOEnmIJRjahPB1PFBnHFvorEOtxB2oLQxDKHts=
X-Gm-Gg: AZFdTZemd2eXbOLts/LIAB96o60N54eoNhoWE4lsZVUcKOECOSPtPNbVk4aXRwdKT0c
 7ZXNEJccQdP/o+5DbsVbR9ieUU5DXP1L7z1GWINIG26a2AkeTpnjGKVcGt8qGdUr7fByj3uNAod
 YUwrLs9DAH3071RJ1wNlPkEDmVBAQ/u3WwiiiHZEY/HO19haFd9PkWvawrgMMwkBj2DPKhfZGqx
 lA3pqTtqfwAxbPmR8DnxU0rFXa/aI2L09S6mpBvrVKS4pgtTYWODoEJuMq53NByPn3lVVfQUgOw
 n5USrCSGRXaXQ4eiQrpXxhoVWYTtCk8ci8YOIo/x2MgaMLgUiBqzIYnJcFrtRJa/ZGMzuVnUT8K
 U2y1lJFYwFwhcqn/pPNW2TsZBumP02SJ6f8N5PjyUdAJOq4uVvKa9UyTJkCBvEXnh62l+g69nSI
 EBUfdtBEqhWSYt+9xllPa+UoDVMRMB7T8MT3s0cxJGb0mSNbN7GtV0DSKJdNrbrTK7u4T8cSYrz
 S2kZa5Qu9UrotLk70dF+AQ3xZXZ9NznzWAhe4tsqMdc2sjVeA3NbbT9cNYPRWmdfdt64t3dYExs
 emNipPCr3qTo4UDMZLQFUYmBO6hN0NBQqLzNesRvq6F2LYekX5Oo5GmmggrumomFlEKHraBvbbG
 XX3kA2rKSPf5E2QXVZEHUOyPVoUrTkghPXRwn136H/M1SUgDRDqA8mw==
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr18145149a91.38.1798583993817; 
 Tue, 29 Dec 2026 14:39:53 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:52 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:40 -0800
Subject: [PATCH RFC next 10/10] bootstd: eth: asynchronous parallel link
 discovery across ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-10-14ff35b30222@wkennington.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ethernet links can take several seconds to come up, and driver start()
calls can block or yield cooperatively during autonegotiation. Standard
boot otherwise skips any port that fails to start immediately, passing
over the network before links finish coming up.

Add CONFIG_BOOTDEV_ETH_LINK_TIMEOUT (default 0 outside sandbox) and
per-scan link discovery state owned by struct bootflow_iter:
- Discovery state is initialized per scan (and per label) and freed by
  iter->cleanup in bootflow_iter_uninit(), so repeated 'bootflow scan'
  invocations each perform fresh link waiting rather than relying on a
  one-shot cached hunter.
- A single shared deadline from scan start is checked before every
  eth_start_udev() call so expired ports do not trigger extra start()
  attempts.
- With CONFIG_UTHREAD enabled, one cooperative worker thread runs per
  watched Ethernet port without a round synchronization barrier: as
  soon as any port becomes ready, waiting ports defer via ucp->again
  and the ready port is scanned immediately while slower ports keep
  progressing in the background.
- Background workers are always drained before returning a valid
  bootflow (so callers such as 'bootflow scan -b' never boot with live
  uthreads), on Ctrl-C abort, and in bootflow_iter_uninit(). Cancelled
  workers are respawned if scanning continues within the deadline.
- Without CONFIG_UTHREAD, the same state machine falls back to
  round-robin polling with the same pre-start deadline check.

Add unit tests covering late links and repeated scans, pre-start
deadline enforcement, barrier-free fast-port scanning with early-exit
worker draining, Ctrl-C cancellation, and end-to-end late-link DHCPv6
EFI boot of helloworld.efi.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 net/Kconfig         |  18 +++
 net/eth_bootdev.c   | 337 +++++++++++++++++++++++++++++++++++++++++++++++++++
 test/boot/bootdev.c | 340 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 test/dm/lwip_ipv6.c |  81 +++++++++++++
 4 files changed, 776 insertions(+)

diff --git a/net/Kconfig b/net/Kconfig
index 44b7a38c593..1f6df108d2b 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -276,6 +276,24 @@ config BOOTDEV_ETH
 	  an operating system over the network, using the PXE (Preboot
 	  Execution Environment) protocol.
 
+config BOOTDEV_ETH_LINK_TIMEOUT
+	int "Time to wait for Ethernet links when scanning (ms)"
+	depends on BOOTDEV_ETH
+	default 1000 if SANDBOX
+	default 0
+	help
+	  Ethernet links can take several seconds to come up. Standard boot
+	  scans the Ethernet bootdevs as soon as they have been found, so on
+	  some boards down links are passed over before autonegotiation
+	  finishes.
+
+	  Set this to the per-scan time in milliseconds to wait for Ethernet
+	  devices to start. With CONFIG_UTHREAD enabled, each port runs its
+	  link-wait loop in a cooperative worker thread so ready ports proceed
+	  immediately without waiting for slow or unconnected ports; slower
+	  ports are revisited if their links come up before the timeout. Use 0
+	  to disable this.
+
 config NET_RANDOM_ETHADDR
 	bool "Random ethaddr if unset"
 	help
diff --git a/net/eth_bootdev.c b/net/eth_bootdev.c
index b52e6b17930..2ff3e94862d 100644
--- a/net/eth_bootdev.c
+++ b/net/eth_bootdev.c
@@ -12,15 +12,338 @@
 #include <bootflow.h>
 #include <command.h>
 #include <bootmeth.h>
+#include <console.h>
 #include <dm.h>
+#include <dm/device-internal.h>
 #include <env.h>
 #include <extlinux.h>
 #include <init.h>
 #include <log.h>
 #include <malloc.h>
 #include <net.h>
+#include <time.h>
+#include <uthread.h>
+#include <linux/delay.h>
 #include <test/test.h>
 
+/* Time to sleep between link-check attempts, in ms */
+#define ETH_BOOTDEV_POLL_MS	100
+/* Sleep quantum inside cooperative worker loop, in ms */
+#define ETH_BOOTDEV_SLEEP_MS	10
+
+/**
+ * enum eth_scan_state - per-port link discovery state within a bootflow scan
+ *
+ * @ETH_SCAN_WAITING: Waiting for the port's link to come up
+ * @ETH_SCAN_CANCELLED: Worker was stopped before link-up; can be respawned
+ *	if scan time remains
+ * @ETH_SCAN_READY: Port started successfully and is waiting to be scanned
+ * @ETH_SCAN_CLAIMED: Port has been claimed by eth_get_bootflow() for this scan
+ * @ETH_SCAN_FAILED: Scan deadline expired or user aborted before link-up
+ */
+enum eth_scan_state {
+	ETH_SCAN_WAITING,
+	ETH_SCAN_CANCELLED,
+	ETH_SCAN_READY,
+	ETH_SCAN_CLAIMED,
+	ETH_SCAN_FAILED,
+};
+
+struct eth_scan;
+
+struct eth_scan_slot {
+	struct eth_scan *scan;
+	struct udevice *dev;
+	enum eth_scan_state state;
+};
+
+struct eth_scan {
+	ulong start;
+	unsigned int grp;
+	int cur_label;
+	bool cancel;
+	bool aborted;
+	int num_slots;
+	struct eth_scan_slot slots[];
+};
+
+static struct eth_scan_slot *eth_scan_find(struct eth_scan *scan,
+					   struct udevice *dev)
+{
+	int i;
+
+	for (i = 0; i < scan->num_slots; i++) {
+		if (scan->slots[i].dev == dev)
+			return &scan->slots[i];
+	}
+
+	return NULL;
+}
+
+static bool eth_scan_has_ready(struct eth_scan *scan)
+{
+	int i;
+
+	for (i = 0; i < scan->num_slots; i++) {
+		if (scan->slots[i].state == ETH_SCAN_READY)
+			return true;
+	}
+
+	return false;
+}
+
+static void eth_scan_poll_once(struct eth_scan_slot *slot)
+{
+	struct eth_scan *scan = slot->scan;
+	struct udevice *media = dev_get_parent(slot->dev);
+
+	if (scan->aborted ||
+	    get_timer(scan->start) >= CONFIG_BOOTDEV_ETH_LINK_TIMEOUT) {
+		slot->state = ETH_SCAN_FAILED;
+		return;
+	}
+	if (!eth_start_udev(media)) {
+		eth_halt_udev(media);
+		slot->state = ETH_SCAN_READY;
+		return;
+	}
+	if (scan->aborted ||
+	    get_timer(scan->start) >= CONFIG_BOOTDEV_ETH_LINK_TIMEOUT)
+		slot->state = ETH_SCAN_FAILED;
+}
+
+static void eth_scan_sleep(struct eth_scan *scan)
+{
+	ulong wait_start = get_timer(0);
+
+	while (!scan->cancel && !scan->aborted &&
+	       get_timer(wait_start) < ETH_BOOTDEV_POLL_MS &&
+	       get_timer(scan->start) < CONFIG_BOOTDEV_ETH_LINK_TIMEOUT)
+		mdelay(ETH_BOOTDEV_SLEEP_MS);
+}
+
+static void eth_scan_worker(void *arg)
+{
+	struct eth_scan_slot *slot = arg;
+	struct eth_scan *scan = slot->scan;
+
+	for (;;) {
+		if (scan->cancel) {
+			slot->state = ETH_SCAN_CANCELLED;
+			return;
+		}
+		eth_scan_poll_once(slot);
+		if (slot->state != ETH_SCAN_WAITING)
+			return;
+		if (scan->cancel) {
+			slot->state = ETH_SCAN_CANCELLED;
+			return;
+		}
+		eth_scan_sleep(scan);
+	}
+}
+
+static void eth_scan_spawn(struct eth_scan *scan, enum eth_scan_state match)
+{
+	int i;
+
+	if (!CONFIG_IS_ENABLED(UTHREAD))
+		return;
+
+	for (i = 0; i < scan->num_slots; i++) {
+		struct eth_scan_slot *slot = &scan->slots[i];
+
+		if (slot->state != match)
+			continue;
+		if (scan->aborted ||
+		    get_timer(scan->start) >= CONFIG_BOOTDEV_ETH_LINK_TIMEOUT) {
+			slot->state = ETH_SCAN_FAILED;
+			continue;
+		}
+		slot->state = ETH_SCAN_WAITING;
+		if (uthread_create(NULL, eth_scan_worker, slot, 0, scan->grp))
+			slot->state = ETH_SCAN_FAILED;
+	}
+}
+
+static void eth_scan_drain(struct eth_scan *scan)
+{
+	int i;
+
+	if (!scan)
+		return;
+	if (CONFIG_IS_ENABLED(UTHREAD)) {
+		scan->cancel = true;
+		while (!uthread_grp_done(scan->grp))
+			uthread_schedule();
+		/* Reap finished thread stacks */
+		uthread_schedule();
+		scan->cancel = false;
+	}
+	if (scan->aborted) {
+		for (i = 0; i < scan->num_slots; i++) {
+			if (scan->slots[i].state == ETH_SCAN_WAITING ||
+			    scan->slots[i].state == ETH_SCAN_CANCELLED)
+				scan->slots[i].state = ETH_SCAN_FAILED;
+		}
+	}
+}
+
+static void eth_scan_cleanup(struct bootflow_iter *iter)
+{
+	struct eth_scan *scan = iter->priv;
+
+	if (!scan)
+		return;
+	eth_scan_drain(scan);
+	free(scan);
+	iter->priv = NULL;
+	iter->cleanup = NULL;
+}
+
+static struct eth_scan *eth_scan_init(struct bootflow_iter *iter,
+				      struct udevice *dev)
+{
+	bool single = iter->flags &
+		(BOOTFLOWIF_SINGLE_DEV | BOOTFLOWIF_SINGLE_MEDIA);
+	struct eth_scan *scan = iter->priv;
+	struct udevice *bdev;
+	struct uclass *uc;
+	int count = 0, idx = 0;
+
+	if (scan) {
+		if (scan->cur_label == iter->cur_label)
+			return scan;
+		eth_scan_cleanup(iter);
+	}
+
+	if (single) {
+		count = 1;
+	} else {
+		uclass_id_foreach_dev(UCLASS_BOOTDEV, bdev, uc) {
+			if (bdev->driver == DM_DRIVER_GET(eth_bootdev))
+				count++;
+		}
+	}
+
+	scan = calloc(1, sizeof(*scan) + count * sizeof(scan->slots[0]));
+	if (!scan)
+		return NULL;
+	scan->start = get_timer(0);
+	scan->cur_label = iter->cur_label;
+	if (CONFIG_IS_ENABLED(UTHREAD))
+		scan->grp = uthread_grp_new_id();
+
+	if (single) {
+		if (!device_probe(dev_get_parent(dev))) {
+			scan->slots[idx].scan = scan;
+			scan->slots[idx].dev = dev;
+			scan->slots[idx].state = ETH_SCAN_WAITING;
+			idx++;
+		}
+	} else {
+		uclass_id_foreach_dev(UCLASS_BOOTDEV, bdev, uc) {
+			if (bdev->driver != DM_DRIVER_GET(eth_bootdev))
+				continue;
+			if (device_probe(dev_get_parent(bdev)))
+				continue;
+			scan->slots[idx].scan = scan;
+			scan->slots[idx].dev = bdev;
+			scan->slots[idx].state = ETH_SCAN_WAITING;
+			idx++;
+		}
+	}
+	scan->num_slots = idx;
+
+	iter->priv = scan;
+	iter->cleanup = eth_scan_cleanup;
+	eth_scan_spawn(scan, ETH_SCAN_WAITING);
+
+	return scan;
+}
+
+/**
+ * eth_bootdev_wait_link() - wait until an Ethernet bootdev can be scanned
+ *
+ * Waits for @dev's link up to CONFIG_BOOTDEV_ETH_LINK_TIMEOUT from the start
+ * of this scan, unless another watched Ethernet bootdev becomes ready first.
+ * In that case @dev asks the iterator to revisit it later and returns -EAGAIN
+ * without blocking on other ports' start() calls.
+ *
+ * @dev: Bootdev to wait for
+ * @iter: Active bootflow iterator
+ * Return: 0 if ready to scan, -EAGAIN to defer, -ENETDOWN on timeout/abort,
+ *	-ENOMEM on allocation failure
+ */
+static int eth_bootdev_wait_link(struct udevice *dev,
+				 struct bootflow_iter *iter)
+{
+	struct bootdev_uc_plat *ucp = dev_get_uclass_plat(dev);
+	struct eth_scan_slot *slot;
+	struct eth_scan *scan;
+	int i;
+
+	scan = eth_scan_init(iter, dev);
+	if (!scan)
+		return -ENOMEM;
+
+	slot = eth_scan_find(scan, dev);
+	if (!slot)
+		return -ENETDOWN;
+
+	if (slot->state == ETH_SCAN_CLAIMED)
+		return 0;
+	if (slot->state == ETH_SCAN_FAILED)
+		return -ENETDOWN;
+	if (slot->state == ETH_SCAN_READY) {
+		slot->state = ETH_SCAN_CLAIMED;
+		return 0;
+	}
+	if (slot->state == ETH_SCAN_CANCELLED) {
+		if (CONFIG_IS_ENABLED(UTHREAD))
+			eth_scan_spawn(scan, ETH_SCAN_CANCELLED);
+		else
+			slot->state = ETH_SCAN_WAITING;
+	}
+
+	while (slot->state == ETH_SCAN_WAITING && !eth_scan_has_ready(scan)) {
+		if (ctrlc()) {
+			scan->aborted = true;
+			eth_scan_drain(scan);
+			break;
+		}
+		if (CONFIG_IS_ENABLED(UTHREAD)) {
+			if (!uthread_schedule())
+				break;
+		} else {
+			for (i = 0; i < scan->num_slots; i++) {
+				if (ctrlc()) {
+					scan->aborted = true;
+					eth_scan_drain(scan);
+					break;
+				}
+				if (scan->slots[i].state == ETH_SCAN_WAITING)
+					eth_scan_poll_once(&scan->slots[i]);
+			}
+			if (slot->state == ETH_SCAN_WAITING &&
+			    !eth_scan_has_ready(scan) && !scan->aborted)
+				mdelay(ETH_BOOTDEV_POLL_MS);
+		}
+	}
+
+	if (slot->state == ETH_SCAN_READY) {
+		slot->state = ETH_SCAN_CLAIMED;
+		return 0;
+	}
+	if (slot->state == ETH_SCAN_WAITING ||
+	    slot->state == ETH_SCAN_CANCELLED) {
+		ucp->again = true;
+		return -EAGAIN;
+	}
+
+	return -ENETDOWN;
+}
+
 static int eth_save_env(const char *name, char **savedp)
 {
 	const char *val = env_get(name);
@@ -50,6 +373,12 @@ static int eth_get_bootflow(struct udevice *dev, struct bootflow_iter *iter,
 	if (ret)
 		return log_msg_ret("check", ret);
 
+	if (CONFIG_BOOTDEV_ETH_LINK_TIMEOUT) {
+		ret = eth_bootdev_wait_link(dev, iter);
+		if (ret)
+			return log_msg_ret("lnk", ret);
+	}
+
 	snprintf(name, sizeof(name), "%s.%d", dev->name, iter->part);
 	bflow->name = strdup(name);
 	if (!bflow->name)
@@ -106,6 +435,14 @@ out:
 	}
 	free(saved_ethact);
 
+	/*
+	 * Stop background link-wait workers before returning a valid bootflow,
+	 * since callers such as 'bootflow scan -b' may immediately boot it
+	 * before calling bootflow_iter_uninit().
+	 */
+	if (!ret && CONFIG_BOOTDEV_ETH_LINK_TIMEOUT && iter->priv)
+		eth_scan_drain(iter->priv);
+
 	return ret;
 }
 
diff --git a/test/boot/bootdev.c b/test/boot/bootdev.c
index 3dcb09d6dec..bd45c8f49a4 100644
--- a/test/boot/bootdev.c
+++ b/test/boot/bootdev.c
@@ -7,6 +7,7 @@
  */
 
 #include <bootstd.h>
+#include <console.h>
 #include <dm.h>
 #include <bootdev.h>
 #include <bootflow.h>
@@ -16,7 +17,10 @@
 #include <mapmem.h>
 #include <net.h>
 #include <os.h>
+#include <time.h>
+#include <uthread.h>
 #include <asm/eth.h>
+#include <linux/delay.h>
 #include <test/ut.h>
 #include "bootstd_common.h"
 
@@ -239,6 +243,342 @@ static int bootdev_test_eth_select(struct unit_test_state *uts)
 }
 BOOTSTD_TEST(bootdev_test_eth_select, UTF_DM | UTF_SCAN_FDT | UTF_ETH_BOOTDEV);
 
+/* Number of times that the first Ethernet device still refuses to start */
+static int bootdev_test_eth_fails;
+
+/* Fail to start for a while, as a device whose link is coming up would */
+static int bootdev_test_eth_late_link(struct udevice *dev)
+{
+	if (!bootdev_test_eth_fails)
+		return 0;
+	bootdev_test_eth_fails--;
+
+	return -EIO;
+}
+
+static int bootdev_test_eth_scan(struct unit_test_state *uts, bool targets,
+				 int fails, int *againp, int *downp,
+				 int *scannedp, int *otherp)
+{
+	int flags = BOOTFLOWIF_ALL | BOOTFLOWIF_SKIP_GLOBAL;
+	const char *label = targets ? NULL : "dhcp";
+	const char *old = env_get("ethact");
+	struct bootflow_iter iter;
+	struct bootflow bflow;
+	char *saved = old ? strdup(old) : NULL;
+	int ret;
+
+	ut_assert(!old || saved);
+	*againp = 0;
+	*downp = 0;
+	*scannedp = 0;
+	*otherp = 0;
+
+	bootdev_test_eth_fails = fails;
+	sandbox_eth_set_start_handler(0, bootdev_test_eth_late_link);
+
+	/* Stop the bootmeths from actually using the network */
+	test_set_eth_enable(false);
+
+	if (targets) {
+		ut_assertok(bootstd_test_drop_bootdev_order(uts));
+		ut_assertok(env_set("boot_targets", "dhcp"));
+	}
+
+	for (ret = bootflow_scan_first(NULL, label, &iter, flags, &bflow);
+	     ret != -ENODEV; ret = bootflow_scan_next(&iter, &bflow)) {
+		if (ret != -ENOTSUPP &&
+		    !strcmp("eth@10002000.bootdev", bflow.dev->name)) {
+			if (ret == -EAGAIN)
+				++*againp;
+			else if (ret == -ENETDOWN)
+				++*downp;
+			else
+				++*scannedp;
+		}
+		if (ret != -ENOTSUPP &&
+		    !strcmp("eth@10003000.bootdev", bflow.dev->name))
+			++*otherp;
+		bootflow_free(&bflow);
+	}
+	bootflow_iter_uninit(&iter);
+
+	sandbox_eth_set_start_handler(0, NULL);
+	ut_assertok(env_set("boot_targets", NULL));
+	ut_assertok(env_set("ethact", saved));
+	free(saved);
+
+	return 0;
+}
+
+/*
+ * Check that a port with a late link is deferred while ready ports scan,
+ * revisited once ready, and that repeated scans each restart link discovery.
+ */
+static int bootdev_test_eth_link_wait(struct unit_test_state *uts)
+{
+	int again, down, scanned, other;
+
+	if (!CONFIG_BOOTDEV_ETH_LINK_TIMEOUT)
+		return -EAGAIN;
+
+	/* First scan with label */
+	ut_assertok(bootdev_test_eth_scan(uts, false, 2, &again, &down,
+					  &scanned, &other));
+	ut_assert(again > 0);
+	ut_asserteq(0, down);
+	ut_assert(scanned > 0);
+	ut_assert(other > 0);
+	ut_asserteq(0, bootdev_test_eth_fails);
+
+	/* Repeated scan with boot_targets without resetting hunters */
+	ut_assertok(bootdev_test_eth_scan(uts, true, 2, &again, &down,
+					  &scanned, &other));
+	ut_assert(again > 0);
+	ut_asserteq(0, down);
+	ut_assert(scanned > 0);
+	ut_assert(other > 0);
+	ut_asserteq(0, bootdev_test_eth_fails);
+
+	return 0;
+}
+BOOTSTD_TEST(bootdev_test_eth_link_wait, UTF_DM | UTF_SCAN_FDT |
+	     UTF_ETH_BOOTDEV);
+
+struct bootdev_eth_timeout_ctx {
+	int starts;
+	ulong step_ms;
+};
+
+static int bootdev_test_eth_timeout_start(struct udevice *dev)
+{
+	struct eth_sandbox_priv *priv = dev_get_priv(dev);
+	struct bootdev_eth_timeout_ctx *ctx = priv->priv;
+
+	ctx->starts++;
+	timer_test_add_offset(ctx->step_ms);
+
+	return -EIO;
+}
+
+/* Check that link waiting stops at the deadline with no extra start() */
+static int bootdev_test_eth_timeout(struct unit_test_state *uts)
+{
+	struct bootdev_eth_timeout_ctx ctx;
+	struct bootflow_iter iter;
+	struct bootflow bflow;
+	int down = 0;
+	int ret;
+
+	if (!CONFIG_BOOTDEV_ETH_LINK_TIMEOUT)
+		return -EAGAIN;
+
+	test_set_eth_enable(false);
+
+	/* Case 1: start() itself advances past the deadline */
+	ctx.starts = 0;
+	ctx.step_ms = CONFIG_BOOTDEV_ETH_LINK_TIMEOUT + 100;
+	sandbox_eth_set_priv(0, &ctx);
+	sandbox_eth_set_start_handler(0, bootdev_test_eth_timeout_start);
+
+	for (ret = bootflow_scan_first(NULL, "eth@10002000.bootdev", &iter,
+				       BOOTFLOWIF_ALL | BOOTFLOWIF_SKIP_GLOBAL,
+				       &bflow);
+	     ret != -ENODEV; ret = bootflow_scan_next(&iter, &bflow)) {
+		if (ret == -ENETDOWN)
+			down++;
+		bootflow_free(&bflow);
+	}
+	bootflow_iter_uninit(&iter);
+	ut_asserteq(1, ctx.starts);
+	ut_assert(down > 0);
+
+	/* Case 2: sleep crosses the deadline before a second start() */
+	ctx.starts = 0;
+	ctx.step_ms = CONFIG_BOOTDEV_ETH_LINK_TIMEOUT - 5;
+	down = 0;
+	for (ret = bootflow_scan_first(NULL, "eth@10002000.bootdev", &iter,
+				       BOOTFLOWIF_ALL | BOOTFLOWIF_SKIP_GLOBAL,
+				       &bflow);
+	     ret != -ENODEV; ret = bootflow_scan_next(&iter, &bflow)) {
+		if (ret == -ENETDOWN)
+			down++;
+		bootflow_free(&bflow);
+	}
+	bootflow_iter_uninit(&iter);
+	ut_asserteq(1, ctx.starts);
+	ut_assert(down > 0);
+
+	sandbox_eth_set_start_handler(0, NULL);
+	sandbox_eth_set_priv(0, NULL);
+
+	return 0;
+}
+BOOTSTD_TEST(bootdev_test_eth_timeout, UTF_DM | UTF_SCAN_FDT |
+	     UTF_ETH_BOOTDEV);
+
+struct bootdev_eth_barrier_ctx {
+	bool eth0_in_start;
+	bool eth1_pinned;
+	bool eth1_scanned_while_blocked;
+};
+
+static int bootdev_test_eth_blocking_start(struct udevice *dev)
+{
+	struct eth_sandbox_priv *priv = dev_get_priv(dev);
+	struct bootdev_eth_barrier_ctx *ctx = priv->priv;
+	const char *rot = env_get("ethrotate");
+	int i;
+
+	if (rot && !strcmp(rot, "no"))
+		return -EIO;
+
+	ctx->eth0_in_start = true;
+	for (i = 0; i < 1000; i++)
+		uthread_schedule();
+	ctx->eth0_in_start = false;
+
+	return 0;
+}
+
+static int bootdev_test_eth_fast_start(struct udevice *dev)
+{
+	struct eth_sandbox_priv *priv = dev_get_priv(dev);
+	struct bootdev_eth_barrier_ctx *ctx = priv->priv;
+	const char *rot = env_get("ethrotate");
+
+	if (rot && !strcmp(rot, "no")) {
+		ctx->eth1_pinned = true;
+		ctx->eth1_scanned_while_blocked = ctx->eth0_in_start;
+		return -EIO;
+	}
+
+	return 0;
+}
+
+/*
+ * Check that a ready port proceeds without waiting for a slow port's start()
+ * to return, and that bootflow_iter_uninit() drains active workers cleanly.
+ */
+static int bootdev_test_eth_no_barrier(struct unit_test_state *uts)
+{
+	struct bootdev_eth_barrier_ctx ctx = {};
+	const char *old = env_get("ethact");
+	const char *old_scr = env_get("boot_script_dhcp");
+	char *saved = old ? strdup(old) : NULL;
+	char *saved_scr = old_scr ? strdup(old_scr) : NULL;
+	struct udevice *bootstd, *bmeth, *eth0, *eth1;
+	struct bootflow_iter iter;
+	struct bootflow bflow;
+	int ret;
+
+	if (!CONFIG_BOOTDEV_ETH_LINK_TIMEOUT) {
+		free(saved);
+		free(saved_scr);
+		return -EAGAIN;
+	}
+
+	ut_assert(!old || saved);
+	ut_assert(!old_scr || saved_scr);
+	test_set_eth_enable(true);
+	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
+	ut_assertok(device_bind_driver(bootstd, "bootmeth_script", "script",
+				       &bmeth));
+	ut_assertok(uclass_get_device(UCLASS_ETH, 0, &eth0));
+	ut_assertok(uclass_get_device(UCLASS_ETH, 1, &eth1));
+	ut_assertok(bootdev_setup_for_dev(eth0, "eth_bootdev"));
+	ut_assertok(bootdev_setup_for_dev(eth1, "eth_bootdev"));
+	ut_assertok(env_set("boot_script_dhcp", "boot.scr.uimg"));
+
+	sandbox_eth_set_priv(0, &ctx);
+	sandbox_eth_set_priv(1, &ctx);
+	sandbox_eth_set_start_handler(0, bootdev_test_eth_blocking_start);
+	sandbox_eth_set_start_handler(1, bootdev_test_eth_fast_start);
+
+	for (ret = bootflow_scan_first(NULL, "dhcp", &iter,
+				       BOOTFLOWIF_ALL | BOOTFLOWIF_SKIP_GLOBAL,
+				       &bflow);
+	     ret != -ENODEV; ret = bootflow_scan_next(&iter, &bflow)) {
+		bool done = ret != -EAGAIN &&
+			    !strcmp("eth@10003000.bootdev", bflow.dev->name) &&
+			    !strcmp("script", bflow.method->name);
+
+		bootflow_free(&bflow);
+		if (done)
+			break;
+	}
+	/* Early exit must drain eth0's still-running worker */
+	bootflow_iter_uninit(&iter);
+
+	ut_assert(ctx.eth1_pinned);
+	ut_asserteq(CONFIG_IS_ENABLED(UTHREAD), ctx.eth1_scanned_while_blocked);
+	ut_assert(!ctx.eth0_in_start);
+
+	sandbox_eth_set_start_handler(0, NULL);
+	sandbox_eth_set_start_handler(1, NULL);
+	sandbox_eth_set_priv(0, NULL);
+	sandbox_eth_set_priv(1, NULL);
+	ut_assertok(env_set("boot_script_dhcp", saved_scr));
+	ut_assertok(env_set("ethact", saved));
+	eth_set_current();
+	free(saved_scr);
+	free(saved);
+
+	return 0;
+}
+BOOTSTD_TEST(bootdev_test_eth_no_barrier, UTF_DM | UTF_SCAN_FDT);
+
+static int bootdev_test_eth_cancel_start(struct udevice *dev)
+{
+	struct eth_sandbox_priv *priv = dev_get_priv(dev);
+	int *starts = priv->priv;
+
+	(*starts)++;
+	console_in_puts("\x03");
+
+	return -EIO;
+}
+
+/* Check that Ctrl-C aborts link waiting promptly and drains workers */
+static int bootdev_test_eth_cancel(struct unit_test_state *uts)
+{
+	struct bootflow_iter iter;
+	struct bootflow bflow;
+	int starts = 0, down = 0;
+	int ctrlc_state, ret;
+
+	if (!CONFIG_BOOTDEV_ETH_LINK_TIMEOUT)
+		return -EAGAIN;
+
+	test_set_eth_enable(false);
+	sandbox_eth_set_priv(0, &starts);
+	sandbox_eth_set_start_handler(0, bootdev_test_eth_cancel_start);
+	ctrlc_state = disable_ctrlc(0);
+	clear_ctrlc();
+
+	for (ret = bootflow_scan_first(NULL, "eth@10002000.bootdev", &iter,
+				       BOOTFLOWIF_ALL | BOOTFLOWIF_SKIP_GLOBAL,
+				       &bflow);
+	     ret != -ENODEV; ret = bootflow_scan_next(&iter, &bflow)) {
+		if (ret == -ENETDOWN)
+			down++;
+		bootflow_free(&bflow);
+	}
+	bootflow_iter_uninit(&iter);
+
+	disable_ctrlc(ctrlc_state);
+	clear_ctrlc();
+	sandbox_eth_set_start_handler(0, NULL);
+	sandbox_eth_set_priv(0, NULL);
+
+	ut_asserteq(1, starts);
+	ut_assert(down > 0);
+
+	return 0;
+}
+BOOTSTD_TEST(bootdev_test_eth_cancel, UTF_DM | UTF_SCAN_FDT |
+	     UTF_ETH_BOOTDEV | UTF_CONSOLE);
+
 /* Check bootdev_find_by_any() */
 static int bootdev_test_any(struct unit_test_state *uts)
 {
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index 22b5dae35d2..5e6edbd3556 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -3086,6 +3086,87 @@ static int dm_test_lwip_ip6_bootflow_failover(struct unit_test_state *uts)
 	return ip6_test_run(uts, ip6_test_bootflow_failover);
 }
 DM_TEST(dm_test_lwip_ip6_bootflow_failover, UTF_SCAN_FDT | UTF_CONSOLE);
+
+static int ip6_test_bootflow_fails;
+
+static int ip6_test_bootflow_late_start(struct udevice *dev)
+{
+	if (!ip6_test_bootflow_fails)
+		return 0;
+	ip6_test_bootflow_fails--;
+
+	return -EIO;
+}
+
+/*
+ * Check that when eth0's link comes up late while eth1 is already up but its
+ * DHCPv6 server offers no bootfile URL, bootstd tries eth1 first, revisits
+ * eth0 once its link is ready, downloads helloworld.efi, and boots it cleanly.
+ */
+static int ip6_test_bootflow_late(struct unit_test_state *uts,
+				  struct ip6_test *test)
+{
+	const u8 *efi = (const u8 *)__efi_helloworld_begin;
+	size_t efi_len = __efi_helloworld_end - __efi_helloworld_begin;
+	struct ip6_test test1 = {};
+	struct udevice *eth0, *eth1;
+
+	if (!CONFIG_BOOTDEV_ETH_LINK_TIMEOUT)
+		return -EAGAIN;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_ETH, "eth@10002000",
+					      &eth0));
+	ut_assertok(bootdev_setup_for_dev(eth0, "eth_bootdev"));
+
+	test->rapid = true;
+	test->lease_addr = "2001:db8:1::121";
+	test->boot_url = "http://[fe80::2]:8080/late.efi";
+	test->http_host = "Host: [fe80::2]:8080\r\n";
+	test->http_target = "GET /late.efi HTTP/1.";
+	test->http_body = efi;
+	test->http_body_len = efi_len;
+
+	if (CONFIG_IS_ENABLED(UTHREAD)) {
+		ut_assertok(uclass_get_device_by_name(UCLASS_ETH,
+						      "eth@10003000", &eth1));
+		ut_assertok(bootdev_setup_for_dev(eth1, "eth_bootdev"));
+		test1.rapid = true;
+		test1.lease_addr = "2001:db8:1::122";
+		test1.boot_url = "";
+		sandbox_eth_set_priv(1, &test1);
+		sandbox_eth_set_tx_handler(1, ip6_test_tx);
+	}
+
+	ip6_test_bootflow_fails = 2;
+	sandbox_eth_set_start_handler(0, ip6_test_bootflow_late_start);
+
+	ut_assertok(ip6_test_start_tpm2());
+	console_record_reset_enable();
+	ut_assertok(run_command("bootflow scan -lb dhcpv6", 0));
+
+	sandbox_eth_set_start_handler(0, NULL);
+	if (CONFIG_IS_ENABLED(UTHREAD)) {
+		sandbox_eth_set_tx_handler(1, NULL);
+		sandbox_eth_set_priv(1, NULL);
+	}
+
+	ut_asserteq(0, ip6_test_bootflow_fails);
+	if (CONFIG_IS_ENABLED(UTHREAD)) {
+		ut_asserteq(1, test1.dhcp_solicits);
+		ut_asserteq(0, test1.http_requests);
+	}
+	ut_asserteq(2, test->dhcp_solicits);
+	ut_asserteq(1, test->http_requests);
+	ut_assert(ip6_console_saw("Hello, world!"));
+
+	return 0;
+}
+
+static int dm_test_lwip_ip6_bootflow_late(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_bootflow_late);
+}
+DM_TEST(dm_test_lwip_ip6_bootflow_late, UTF_SCAN_FDT | UTF_CONSOLE);
 #endif
 
 #if CONFIG_IS_ENABLED(WGET_CACERT) || CONFIG_IS_ENABLED(WGET_BUILTIN_CACERT)

-- 
2.98.0.rc2.307.g244b56dba8-goog

