Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B30606A329
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 22:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=npN4HO07;
	dkim=pass (2048-bit key, unprotected) header.d=lex.la header.i=@lex.la header.a=rsa-sha256 header.s=google header.b=c6PIppmG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C94A60604;
	Sun, 29 Nov 2026 22:15:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6yX-bkfEoSMD; Sun, 29 Nov 2026 22:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA91160607
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795990531;
	b=rfR80rVEcaO27vbQ1nd6fFK6niJ2iqh3BKAmNu3OdeJ/yjv1W4T0uBLKy4n87ZSzw0P4
	 j2TGY1YNOEH2T5nxZdbOJd4V4ZgLHJz0KSrn2WaLYjM3zPh7AuO7Fi/V1txJXSRyJDgwX
	 pTzmsWXKjU87TNjAlFG84Usyyk5yHNbEj4yjYnFTjGiriO0zuVW2157t7BKz2VxsTapk5
	 Hz757DO5Y9ccDZW8m6SjgHqSvgknlcj4jiwaOvAglmEkip7tyvZfOONGr+UkjZuV8CPMj
	 UFirkqdmaizSxJxuDcCRvQQHxOgMEfquBHm8zm52OBDQL50nd7JM0Uj0g2Qm0pqrIiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795990531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ReJzY8vdtPz8RJOmV6yOguiwp7j7U3TVbtq+G9t2bEI=;
	b=nO/LEaqPzF7GSQTHaUb7OJa+3N8znB/XCNshhTuQyTmbMm3c1exngmIRzcj16ZZrYpOz
	 QpEy5fOuRJI9x8jhmAxvEZSUXN2rhuCRekKpTuxmN64iFiry72a/f9IxAibcKVIBVICoq
	 OAptTFuHqKy1zeuyErMm+cVE5zdDMzyQ68+jqEXyarkNeEoFlwGtvw5KxhyERtAT5mr+5
	 uIYnlp+5MNSHh3iKuT6EO97+MpJ3iSikL2Uttncc4iHev5VD+L+YzIzqtAn+XlGb6EULe
	 99ACjC9AwIRj2cPf41TNGd6dLEmtyDvToNeHUhv1LJJfHEYjclIE0woTfsIYJvu5fMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795990531;
	bh=ReJzY8vdtPz8RJOmV6yOguiwp7j7U3TVbtq+G9t2bEI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=npN4HO07cVPPmqKA8D0kif5vtPTXS2VlDCQ53rqbYYFM2zRo2jiqxnsDcO42Dz1LQ
	 4w6ljWDdftznpofBE5amj7sp3E8gxdEWhcHwLBdjgx33mKvBqKc+kNd8pJS4qYniDW
	 gp+/IuJ5HLdkUG8NGw0afNap8qoDqoObw2K4CvQJ7TURwkky26oEARuPrjGLXOSrvH
	 byNmpANPoAWQWQdAkph2UWUxElnmRc/VDm46eGcE0cLigNuOQUnUPdDIZu/3DM6syJ
	 Mw1ijBwdTlMoabeYEMPcy6i7cTX32Qs4Zsyp1xQA+6EIRsZ2BQN68cVqF53K4fbB2V
	 VdpbxUGKKlIIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA91160607;
	Sun, 29 Nov 2026 22:15:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 454B643
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 25E8B80BB9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DAPOIg2zFgYL for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 22:15:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CCE480BA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com;
 envelope-from=f@lex.la; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=lex.la
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=lex.la header.i=@lex.la header.a=rsa-sha256
 header.s=google header.b=c6PIppmG
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2CCE480BA6
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:26 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6bab377105dso8847371a12.1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 14:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lex.la; s=google; t=1795990525; x=1796595325; darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ReJzY8vdtPz8RJOmV6yOguiwp7j7U3TVbtq+G9t2bEI=;
 b=c6PIppmGxwebMwvYJMJ+tdvVt5d967xXjY2rDvyxQRkO8tdyJ/TL+nM4gWg45umPge
 VU6kkTINiUHPDdNJilOoCtYp3IoFkqxBZVnCAHVWE0w3ikOXi+UxZYcKtpC7SMskgB9W
 lPzJi6humukfzkax+kfsQcmTWOblyxJfazEJc6AVOLkalLrIUQVDNGmyOBJpxM9DlUWc
 wnZ9HPHRaFHbe3AN07Oi4dzCnXf8u6MvY/DjMug695+K94MwTJXBSKrFjc/PCBcVpFSY
 9TlS8Gjv9zWWSED2cRDCl4f2ao2dglrEInQDoPVSzoHqGfzOghkBBib01VwXU0uVzBbG
 RAcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795990525; x=1796595325;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ReJzY8vdtPz8RJOmV6yOguiwp7j7U3TVbtq+G9t2bEI=;
 b=oJaoPnbjZZl4Hes+jRze8JSB4AZKlwBVpr80YWidfHpbiKdM1NP0dVggcV3lCeGU5f
 aPeyTklx6htddKG/Yetp3lQhLNioByBkc2/rHylSr8t2UFNi5N3IkP2bBlKwYiZw1YEv
 NM00ooN00CfZkpxRbSXr/zB8NdjoJc61bGZMWLi2JxqJMaL9R7zrumOc/p3S2eIz4eCJ
 0pi5ceMzCvBYvXygIMFGc8V7aWF7QHGzZR/yduzmIg78Rr69/VNn+CfNV0gvNy7ByMat
 K8+ho5+tATWsFmIqJFakn9wZ3JS/itVxE0QFe8OWnSTlLMmUbRqdUcNsfHy2+/gnfzG5
 ePYQ==
X-Gm-Message-State: APuU4Z+pTbkQYzTFjqNahYnQ0nMmCuQ4nDd7/RbVvSlYUGTHJZtxWJc7
 UPKRY+aQPv+Ixnpdu6583TWi4oydkcLoTyX8a3Ra4l3YYbl1mwi+doWbbx5P7API6t1OLgZ6OoO
 9noOOibcfvw==
X-Gm-Gg: AZFdTZe6In6cbf/N6A3iDRik4975WUOi7PbHXDVX2fydT/n4HdZoH+91Fn3VA8ic2Pd
 I1LFwdDgMqGrvmfmqEkzf9NJxil1MpvkV4ZZdNFcOQsoBOaxnB8Vd9O7w87kyacACbUc3MN5SSb
 Ms5RggU7PD7lyBJAl+cHR8bUQ7oWjZ4xk8SFZ3L9UJCP+AhZ1dyijK8Q7B0WgjBAE9/8POCALtZ
 nAPt44DOT3fWBGfVoqZDbUWRWx6wwpHyvhX1EBMwaER1KwwZ+FjPs2fyTVj4CzF/j/uVsx4p57V
 d9rS9piYqwUrJVgGfJNGZm1iZshZm04BAg/NCuSUaLOwlEkHDx7neapo9pWq/mXle0l7jUSYjjR
 tBa/dfKvZz4qEBzYa/Me0NtiMEzilBrC4mN3ue2Grru+3Rolx48gGD+hZmridGFxZHrHwYXDLzM
 T1dDT9RQaoF5cxMu44duOvL+aK2O37OewKMQN0Oxo/cGL9xZOVm/Yu8kFSVEt7YU2zTvA9xmaq2
 8NJPBvHR7HzmQjVLKDq20MeVVNk6ikKSnYFuWDEkaT0Or+lJWzRonhI/oVZYGsSyH6HPgCEEECo
 Sq8gTeSH
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:ff03 with SMTP id
 4fb4d7f45d1cf-6ba92c4090dmr16465251a12.44.1795990524923; 
 Sun, 29 Nov 2026 14:15:24 -0800 (PST)
Received: from remote-01 ([84.17.55.134]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370e77d8sm13175283a12.14.2026.11.29.14.15.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 14:15:24 -0800 (PST)
From: Aleksei Sviridkin <f@lex.la>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Tommy Shih <tommy.shih@airoha.com>,
 Kevin-KW Huang <kevin-kw.huang@airoha.com>,
 Lucien Jheng <lucienzx159@gmail.com>, Daniel Golle <daniel@makrotopia.org>
Subject: [PATCH 0/3] cmd: mdio: probe a PHY that no MAC connects
Date: Mon, 30 Nov 2026 01:15:16 +0300
Message-ID: <20261129221519.80487-1-f@lex.la>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Keenetic KN-1012 (MT7981) the copper port is an Airoha EN8811H
behind a port of the MT7531 switch, which the MAC reaches through a
fixed link. U-Boot never configures that PHY, so its firmware is never
loaded, and Linux attaches the port before its root filesystem with the
firmware is mounted. The port stays dead.

The usual answer is board code, as in board/gdsys/a38x/ihs_phys.c, but
there is no board to put it in: U-Boot has no KN-1012 port, and the
stock loader chainloads a U-Boot that OpenWrt builds. The switch driver
is not the place either, since mt7531 in U-Boot sets up the CPU port
and the internal PHYs and has no attach path for an external PHY. So
this series adds a command that a board environment can run from
preboot.

Patch 1 adds phy_interface_by_name() for the interface argument. The
adin PHY driver and the SoCFPGA XGMAC open-code the same lookup and
could use it later. Patch 2 lets phy_get_ofnode() handle a PHY with
neither a udevice nor a node, which is what the KN-1012 has. Patch 3
adds "mdio probe", its documentation and sandbox tests.

Tested on sandbox and on the KN-1012 with the series on top of
v2026.07: with "mdio probe ethernet@15100000 d 2500base-x" in preboot
the port links at 1 Gbps, and without it the port stays down.

Aleksei Sviridkin (3):
  net: phy: add phy_interface_by_name()
  net: phy: phy_get_ofnode: handle a PHY without a udevice
  cmd: mdio: add the probe subcommand

 arch/sandbox/dts/test.dts      |   4 ++
 cmd/mdio.c                     |  75 +++++++++++++++++++++++++
 doc/usage/cmd/mdio.rst         |  97 ++++++++++++++++++++++++++++++++
 drivers/core/ofnode.c          |   8 +--
 drivers/net/mdio_mux_sandbox.c |   2 +-
 drivers/net/mdio_sandbox.c     |   8 ++-
 include/phy.h                  |   4 +-
 include/phy_interface.h        |  17 ++++++
 test/cmd/Makefile              |   1 +
 test/cmd/mdio.c                | 100 +++++++++++++++++++++++++++++++++
 test/dm/mdio.c                 |  14 ++++-
 test/dm/mdio_mux.c             |   2 +-
 12 files changed, 323 insertions(+), 9 deletions(-)
 create mode 100644 doc/usage/cmd/mdio.rst
 create mode 100644 test/cmd/mdio.c

-- 
2.53.0

