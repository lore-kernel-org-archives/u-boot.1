Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E94606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W1O7VBer;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FLWgzaQy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9B176070D;
	Tue, 29 Dec 2026 22:39:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uF-0XzRder46; Tue, 29 Dec 2026 22:39:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6F874606F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583988;
	b=j6ziAXyYFpl18auWa98ahj/qYM4Nu248bkYvqp4rbDHOlRhUULJs4/n/Rip00kMNE/KF
	 K/5Mz3m6lGl2zWlKf+Dh6Idagj/RKET0by+xxnU/6i+VO2h3+Kh/WfyMwrwUuWOx9L96e
	 pBfUYcsujZWAogBj9a3VlBO0fnbH46Hkq5EcwVmr0/5y5078MN+yTOz53BYE1QEZKuRRQ
	 mhk1dcgzQQOO7LXeb3BrXndL5AsrPpM01XsqWv2nv8qMoHJ4iuqizbNpu7HgvxB1Cpc8F
	 J+qRxJQOto/VX6yx5e/EigS9VWj/y27CVdRIL3jVUAxYC6xGmOxvXBOZXdthBsZEBCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rxM9rh67KH+xPkmbdMx3UFHwlqB56R+NyqIYnsSZ/+o=;
	b=sxY5BQYArc4Yh6yj2bRDHkMMCjLJzmVdDfP0QIyK0XWbTPjNrZd2K/YWl8Oz0cfT4/TI
	 t6CNZIhXENts4uwstJT8FhgUxUlFofcsNgt7RuXksXAoImtpJAecHqJGNghQhoHkvHPxz
	 nHxjb7LmqU3I3VhFTuvuFmhLBHHYWIocBSki5Gbcwp5vTh9OqvdW3uNmsd5fLDROrCVOx
	 aON5LN7vVZGUCcwP0tfMmuypU5UyE+WalM7buerpAkjfADvEUfk/6p6eWzPY1VD2HuEJb
	 k0Pt0IFQOeL9zpmSzXle1J15Mxfobe8jbBylAD0lK2PZcJ8wTqGkzJRYiRpBOr1eWwQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FLWgzaQy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583988;
	bh=rxM9rh67KH+xPkmbdMx3UFHwlqB56R+NyqIYnsSZ/+o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W1O7VBerOTIqHZ7SrtB4HvFa0e+pWv21fBzmvStcrZcTTqark+TlZVjI03wa/kReT
	 7nXMCoVu+Mr3veLYJOfsVi78T4p8PvPK2bVs1cr3T6KQcpQWm9SyiW9rOqG58Y8H7O
	 CM9euWLydwXhnXxx+VCyNDjr0Jzo+oBtFDeK+lmrvpfQzUMdhXKg0vX1LEQwTqDugq
	 VLjfvjzuiF3EMn9fTIRbCRRK273xl22kHBwGFqe013BwJI0Uynr82b3wdlyd7aSlud
	 I0LIE7b/o47wPT3IeAh9+YDJnAjvfsaI1+ot67zyMPvpDEH+MYmv+kKn1wksKGY4Px
	 MXSWYpD0mkDLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F874606F4;
	Tue, 29 Dec 2026 22:39:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EF62760
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 99A91606C7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wrVkCnuRjHWf for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 54562606F4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1034"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1034; helo=mail-pj1-x1034.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=FLWgzaQy
Received: from mail-pj1-x1034.google.com (mail-pj1-x1034.google.com
 [IPv6:2607:f8b0:4864:20::1034])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 54562606F4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:42 +0000 (UTC)
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3bb7f66702fso3076062a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583982; x=1799188782;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rxM9rh67KH+xPkmbdMx3UFHwlqB56R+NyqIYnsSZ/+o=;
 b=FLWgzaQyJpcaOKTRHHi8VwtU86InjyWrBOAnydJJX2n/tsXQqN8sj5H8qzcpJQSF69
 iUEVjZuXciS+8PV0YIrqAdqD72MlRDp2gpMblSZM1lTJAZ8azYBBQptn1iDnc7hIF2ON
 qcXURhxDeQmq6cn0l+Qke7zTU0KmjfW6mVf4I5sAf/PGVCLWCOQfD2vPQA6m6OFooAu8
 g80XgscqtmNUpc/va27rClQV8m95SkfWQ5MR09OhE1kkJ1h8YSZAw4tbA66yrsuvtStj
 0Gi4DesYSCeRUsDHINF2h0vd/zw+7L8apwrYND2z+aAfNzUp3x99PrENV3/bE9MH+F0M
 eUsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583982; x=1799188782;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rxM9rh67KH+xPkmbdMx3UFHwlqB56R+NyqIYnsSZ/+o=;
 b=ZyFFL03b4ORcLaEyHGtJROMa9FzSn4NK0F8Z1uMlJ3flG0DnQRM2Nwh8OXxV/Lp3aF
 Mc53X1nNIeiIsDBs3XuIRtLTYCD6kp4VjQIjO3A/MbxOhYc/PMlRIj48WXErkaeL4rO2
 L0jAeD148QUAIbU6B4BShuwccrVbJQZTKlNCvFbtAqJu/N4WuXHOmIU1AA0zR7mcVXgA
 M9z6QkUpbcowTxhxZ1bHXSpB1cmO73MB2/O1GSL+mLli4iN+Jo/STIm6Q7tg445HB/SS
 XkUHJd/jgdIYgRfBcQ73Cl3uWSM4l4Yes4E0c6WCHleOZTCa+MZ36yDLiKcqpWiaZTsW
 3luQ==
X-Gm-Message-State: AB4q+uEG4JIES8B4R/sXO9SCTgi3JoljYIRU/eQ5JJcP1E353sN1SZUW
 m5vnyvt8/B2RCqsWAh4UZxUrQGE+SAkn+cnpj1gNu/lTJgPvNRfjtrXUwzdV4n4tMsY=
X-Gm-Gg: AZFdTZdXJSxpsYb9LczALD9dTvKsPfrpYii+NZn+xbD2kyrA+59Jadg0yjA7kfUEC/R
 DC5i3NzEgf8GYWPCIcITwVJm+9P4z/1DwjsJgPbm/qkOBL2kBvgdKMdBAdS1o3Dj4Rb9zpEy+Q7
 rb4CKW7DY51FjEaKKg5pu+vw6qy4MW+3s412oGDA40tRT1h/fx497BGlgYSklWPbTV0tiy22KPW
 OQem5jUGCzCs/Bf6JWjMuw954s2znqEMgN42uKU68M6wr5bsKF3vs7snFVklZ5HGptp1q+eK2Hd
 58bmDnppeQ7irb6IfT9oKEfUidZpOUTQdBkWhyTTvklxOhYRPS9fgy9tsaTtb+g1NLW5rrx0yNM
 49UaKZ9Ix7tbxDoK++1vxL/bgWjuNIM3GOsy+vo0VKCxRA0YCzWBuThdTirY9/oQopTebuMFcHM
 QR6Dnlol79O8SAcadxdSAULy/W8sBq1k1tfitgDWBn2ZNcYXId3d2up3+5iErkfn9ImupczHZDA
 X25J5tre2Wg2UxW95jJxvoYd1R3JZmxooqLVXGmhtfPt58ciCZwKMkyaNdKX7zFEMfaYXNIHPqS
 Wn3Vt3uIpXPYRQfWSCbzdNaf7Tzas1xFru7tueBdMnlP9/N+m3AS5C2kV245JCOWq+5Lz8XOueA
 wSR6BtMsd7rMrja/nMdMIeOLXB4w85zA=
X-Received: by 2002:a17:90b:2f07:b0:3bc:95d5:61a4 with SMTP id
 98e67ed59e1d1-3bc95d56551mr5224768a91.48.1798583982081; 
 Tue, 29 Dec 2026 14:39:42 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:41 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:34 -0800
Subject: [PATCH RFC next 04/10] cmd: add parallel multi-interface netboot
 command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-4-14ff35b30222@wkennington.com>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a standalone netboot command representing our existing downstream
implementation for parallel multi-interface IPv6 network boot. It is
included here as reference for the original behavior we want to replace
with standard bootstd flows in the following patches.

The command spawns one cooperative uthread per named Ethernet device to
bring links up concurrently within a configurable timeout, tries DHCPv6
and HTTP download on each ready port in arrival order, and boots the
downloaded EFI image via bootefi. Workers are drained before invoking
bootefi and respawned if bootefi fails and scan time remains.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 MAINTAINERS   |   1 +
 cmd/Kconfig   |   9 ++
 cmd/Makefile  |   1 +
 cmd/netboot.c | 280 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 291 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 613cd99e2e3..8f8b7654c80 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1376,6 +1376,7 @@ M:	Jerome Forissier <jerome.forissier@arm.com>
 S:	Maintained
 T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git
 F:	cmd/lwip/
+F:	cmd/netboot.c
 F:	configs/qemu_arm64_lwip_defconfig
 F:	include/net-lwip.h
 F:	lib/lwip/Makefile
diff --git a/cmd/Kconfig b/cmd/Kconfig
index 03cccf084d9..534d47e4e40 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -2036,6 +2036,15 @@ config DHCP6_RAPID_COMMIT
 
 endif
 
+config CMD_NETBOOT
+	bool "netboot"
+	depends on NET_LWIP && CMD_DHCP6 && CMD_BOOTEFI_BINARY && UTHREAD
+	help
+	  Bring up one or more Ethernet interfaces concurrently using uthreads,
+	  run DHCPv6 autoload on the first link that comes up, and boot the
+	  downloaded image with bootefi, falling back to later interfaces on
+	  failure.
+
 config BOOTP_MAY_FAIL
 	bool "Allow for the BOOTP/DHCP server to not be found"
 	depends on CMD_BOOTP || CMD_DHCP
diff --git a/cmd/Makefile b/cmd/Makefile
index 24e25f2db78..7f5ab353c20 100644
--- a/cmd/Makefile
+++ b/cmd/Makefile
@@ -136,6 +136,7 @@ ifdef CONFIG_NET_LEGACY
 obj-$(CONFIG_CMD_NET) += net.o net-common.o
 else ifdef CONFIG_NET_LWIP
 obj-$(CONFIG_CMD_NET) += net-common.o
+obj-$(CONFIG_CMD_NETBOOT) += netboot.o
 obj-y += lwip/
 endif
 obj-$(CONFIG_ENV_SUPPORT) += nvedit.o
diff --git a/cmd/netboot.c b/cmd/netboot.c
new file mode 100644
index 00000000000..aa91109c7cf
--- /dev/null
+++ b/cmd/netboot.c
@@ -0,0 +1,280 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <command.h>
+#include <console.h>
+#include <dm/device.h>
+#include <env.h>
+#include <errno.h>
+#include <image.h>
+#include <linux/delay.h>
+#include <linux/kernel.h>
+#include <malloc.h>
+#include <net.h>
+#include <time.h>
+#include <u-boot/schedule.h>
+#include <uthread.h>
+#include <vsprintf.h>
+
+#define NETBOOT_MAX_PORTS 8
+#define NETBOOT_DEFAULT_LINK_TIMEOUT_S 10
+
+enum netboot_state {
+	PORT_WAITING = 0,
+	PORT_READY,
+	PORT_CANCELLED,
+	PORT_FAILED,
+	PORT_TRIED,
+};
+
+struct netboot_port {
+	const char *name;
+	struct udevice *dev;
+	ulong start;
+	ulong timeout_ms;
+	enum netboot_state state;
+	bool announced;
+	bool cancel;
+};
+
+static void link_wait_fn(void *arg)
+{
+	struct netboot_port *port = arg;
+
+	while (!port->cancel) {
+		if (!eth_start_udev(port->dev)) {
+			eth_halt_udev(port->dev);
+			port->state = PORT_READY;
+			return;
+		}
+		if (get_timer(port->start) >= port->timeout_ms) {
+			port->state = PORT_FAILED;
+			return;
+		}
+		for (int i = 0; i < 20 && !port->cancel; i++)
+			mdelay(10);
+	}
+	port->state = PORT_CANCELLED;
+}
+
+static int save_env(const char *name, char **saved)
+{
+	const char *val = env_get(name);
+
+	*saved = NULL;
+	if (!val)
+		return 0;
+	*saved = strdup(val);
+	return *saved ? 0 : -ENOMEM;
+}
+
+static void restore_env(const char *name, char *saved)
+{
+	env_set(name, saved);
+	free(saved);
+}
+
+static void drain_workers(struct netboot_port *ports, int count,
+			  unsigned int grp)
+{
+	for (int i = 0; i < count; i++)
+		ports[i].cancel = true;
+	while (!uthread_grp_done(grp))
+		uthread_schedule();
+	uthread_schedule();
+}
+
+static void spawn_workers(struct netboot_port *ports, int count,
+			  unsigned int grp, enum netboot_state match)
+{
+	for (int i = 0; i < count; i++) {
+		if (ports[i].state != match)
+			continue;
+		ports[i].cancel = false;
+		ports[i].state = PORT_WAITING;
+		if (uthread_create(NULL, link_wait_fn, &ports[i], 0, grp)) {
+			printf("[netboot] Failed to start worker for %s\n",
+			       ports[i].name);
+			ports[i].state = PORT_FAILED;
+		}
+	}
+}
+
+static int try_port_download(struct netboot_port *port, ulong loadaddr,
+			     char **saved_bootfile)
+{
+	char *saved_autoload = NULL;
+	char *saved_autostart = NULL;
+	char *saved_ethrotate = NULL;
+	int ret;
+
+	*saved_bootfile = NULL;
+
+	printf("[netboot] Trying %s...\n", port->name);
+	if (save_env("autoload", &saved_autoload) ||
+	    save_env("autostart", &saved_autostart) ||
+	    save_env("ethrotate", &saved_ethrotate) ||
+	    save_env("bootfile", saved_bootfile))
+		goto out_oom;
+
+	eth_halt();
+	env_set("ethact", port->name);
+	eth_set_current();
+	env_set("autoload", "1");
+	env_set("autostart", "no");
+	env_set("ethrotate", "no");
+	env_set("bootfile", NULL);
+
+	ret = run_commandf("dhcp6 0x%lx", loadaddr);
+	restore_env("autoload", saved_autoload);
+	restore_env("autostart", saved_autostart);
+	restore_env("ethrotate", saved_ethrotate);
+	if (ret == CMD_RET_SUCCESS && env_get_hex("filesize", 0) > 0)
+		return CMD_RET_SUCCESS;
+
+	restore_env("bootfile", *saved_bootfile);
+	*saved_bootfile = NULL;
+	eth_halt_udev(port->dev);
+	eth_halt();
+	return CMD_RET_FAILURE;
+
+out_oom:
+	free(saved_autoload);
+	free(saved_autostart);
+	free(saved_ethrotate);
+	free(*saved_bootfile);
+	*saved_bootfile = NULL;
+	return CMD_RET_FAILURE;
+}
+
+static int do_netboot(struct cmd_tbl *cmdtp, int flag, int argc,
+		      char *const argv[])
+{
+	struct netboot_port ports[NETBOOT_MAX_PORTS] = {};
+	const char *timeout_env = env_get("netboot_link_timeout");
+	ulong timeout_sec = NETBOOT_DEFAULT_LINK_TIMEOUT_S;
+	ulong loadaddr = env_get_ulong("kernel_addr_r", 16,
+				       env_get_ulong("loadaddr", 16,
+						     image_load_addr));
+	char *saved_ethact = NULL;
+	unsigned int grp;
+	int count = 0;
+
+	if (timeout_env && *timeout_env &&
+	    strict_strtoul(timeout_env, 10, &timeout_sec)) {
+		printf("[netboot] Invalid netboot_link_timeout: %s\n",
+		       timeout_env);
+		return CMD_RET_FAILURE;
+	}
+	if (argc >= 3 && !strcmp(argv[1], "-t")) {
+		if (strict_strtoul(argv[2], 10, &timeout_sec))
+			return CMD_RET_USAGE;
+		argv += 2;
+		argc -= 2;
+	}
+	if (argc < 2 || argc - 1 > NETBOOT_MAX_PORTS ||
+	    timeout_sec > ULONG_MAX / 1000)
+		return CMD_RET_USAGE;
+
+	if (save_env("ethact", &saved_ethact))
+		return CMD_RET_FAILURE;
+
+	eth_halt();
+	for (int i = 1; i < argc; i++) {
+		struct udevice *dev = eth_get_dev_by_name(argv[i]);
+		bool dup = false;
+
+		if (!dev) {
+			printf("[netboot] Skipping unknown device %s\n", argv[i]);
+			continue;
+		}
+		for (int j = 0; j < count; j++) {
+			if (ports[j].dev == dev) {
+				dup = true;
+				break;
+			}
+		}
+		if (dup)
+			continue;
+		ports[count].name = argv[i];
+		ports[count].dev = dev;
+		ports[count].start = get_timer(0);
+		ports[count].timeout_ms = timeout_sec * 1000;
+		ports[count].state = PORT_WAITING;
+		count++;
+	}
+	if (!count) {
+		printf("[netboot] No usable Ethernet devices\n");
+		restore_env("ethact", saved_ethact);
+		return CMD_RET_FAILURE;
+	}
+
+	clear_ctrlc();
+	grp = uthread_grp_new_id();
+	spawn_workers(ports, count, grp, PORT_WAITING);
+
+	for (;;) {
+		int ready = -1;
+
+		if (ctrlc() || had_ctrlc())
+			goto out_fail;
+
+		for (int i = 0; i < count; i++) {
+			if (ports[i].state == PORT_READY) {
+				if (!ports[i].announced) {
+					printf("[netboot] %s link up\n",
+					       ports[i].name);
+					ports[i].announced = true;
+				}
+				if (ready < 0)
+					ready = i;
+			}
+		}
+
+		if (ready >= 0) {
+			char *saved_bootfile = NULL;
+
+			ports[ready].state = PORT_TRIED;
+			if (try_port_download(&ports[ready], loadaddr,
+					      &saved_bootfile) ==
+			    CMD_RET_SUCCESS) {
+				drain_workers(ports, count, grp);
+				if (ctrlc() || had_ctrlc()) {
+					restore_env("bootfile", saved_bootfile);
+					goto out_fail;
+				}
+				printf("[netboot] Booting EFI image at 0x%lx from %s\n",
+				       loadaddr, ports[ready].name);
+				if (run_commandf("bootefi 0x%lx", loadaddr) ==
+				    CMD_RET_SUCCESS) {
+					free(saved_bootfile);
+					free(saved_ethact);
+					return CMD_RET_SUCCESS;
+				}
+				restore_env("bootfile", saved_bootfile);
+				eth_halt_udev(ports[ready].dev);
+				eth_halt();
+				if (ctrlc() || had_ctrlc())
+					goto out_fail;
+				spawn_workers(ports, count, grp, PORT_CANCELLED);
+			}
+			continue;
+		}
+
+		if (uthread_grp_done(grp)) {
+			uthread_schedule();
+			break;
+		}
+		schedule();
+	}
+
+	printf("[netboot] All interfaces failed\n");
+out_fail:
+	drain_workers(ports, count, grp);
+	restore_env("ethact", saved_ethact);
+	eth_set_current();
+	return CMD_RET_FAILURE;
+}
+
+U_BOOT_CMD(netboot, NETBOOT_MAX_PORTS + 3, 1, do_netboot,
+	   "bring up interfaces in parallel, DHCPv6 autoload, and bootefi",
+	   "[-t link_timeout_sec] <iface> [iface ...]");

-- 
2.98.0.rc2.307.g244b56dba8-goog

