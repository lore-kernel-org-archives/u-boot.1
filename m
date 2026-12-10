Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C698606A32E
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vpTojt2j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uktjWG4a
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 51BD980A06;
	Thu, 10 Dec 2026 02:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ov8ObkyUF9f4; Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B0E281EDE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796869728;
	b=GFYkRV14xcoy4LDdZTInfTh/l6dUEfULY1p49pzDIZsvPMW50PHH4+3RNyirmGVDFujw
	 jfmf9hS1It706B2fzOTLbOzC1AWgVkarQyVs6wYbeCiFkvvS98y3i8vyhCShd3c60maDK
	 aO+kdmYU6AuNbEh0G1ijGW/X56cEibyjFmadgyVgOSDAKeIU8B43eVdzwjvDTc9vnIwVL
	 6h2rsth5el8mHcqtFKeBtdn3cQ/DHUlGvA+FsQh16dYtWCYWLymqeE9y4PoUBL8bLQsAm
	 AZcuw6rk3cZZdKr8nsiJqK69G0bQ4auOQYwsf5lbGuNqBrGacNuFB4GJhBIiYLkT+xQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796869728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lehbCb/sZEZtYOj1zfTyj0s9Ty34u1tA5KMzQrJd2W8=;
	b=CCqBM0vID0Gc41mdId7XdP5WeysMnakA5j93wUMRMeL+ohhgvC6Bkpc8Tem/Yr/eyqaI
	 xLd8gS2kYXIJhLsFf9ZIY3gMIT4T2eRRQ5S7T0QnXTC+HmyLliUOS0AGaatAKaZUbG7ak
	 /NoLEO5yGHzBdlNK2eaTNQ0tP0OJDk/6f/4r9qQyPR6AGssjK6CXcBrSAcy3uqJuGAPaH
	 bvFi/INpICxluuL5H8oX96rejWugcGcMjh7zTD6L7I7/96RZQ1N/3v4yJC59kNDhMEIsH
	 6Z3aHezbmGlMQftE8tRsYZPbNoZuQ+MF5b3N8yZ8s4urgoEM2FKGuPJ2muR197Jb+Ng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796869728;
	bh=lehbCb/sZEZtYOj1zfTyj0s9Ty34u1tA5KMzQrJd2W8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vpTojt2jEu2N5AQEtad1T+bTeyVNij90YoQ7N5qsWPz3q3wfMmVpnvD2BpMGIPc3g
	 COJw+ebjE+E468tN4CHzrAx+PcwUTTsVECf5M8dyuOpSeSo+Ad66dyQ4kHcR7FY+sx
	 xRUbWKXpCUnnarvwLghhGVkgprAme098me4YcQPNYB1dClzoShCIV3gIo5a/jyUF9v
	 tXeu0MbAArlgrMDZVYScL+3c3sjQymjOdnUmgsV3HVS9/vGkyU0ZFPxqa7eBFgRcrR
	 kgXVI8uHL1LtoRInuiCNpnW8cIjpeQGzs6X278soaELWJgMsj/ZNhaMTeY7/vD8kzl
	 7cR2Ew8V65ENQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B0E281EDE;
	Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F6D02BD
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15A9F60AF4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hcihHQkTwY1v for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:28:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D15D60AFD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uktjWG4a
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4D15D60AFD
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:28:45 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38431138772so2479937eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796869724; x=1797474524;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lehbCb/sZEZtYOj1zfTyj0s9Ty34u1tA5KMzQrJd2W8=;
 b=uktjWG4aXLWHHa7cDHuw8Z+OyqNKdi3CMEiYydAQv7ABHPbexJpSimK0zjuH+bJF2d
 tvc3m6Q06QCKCt29uFQ1Q75rxlb9X1rwue6W4whXIOkKKDd9nwxhF43qiyN1oaOYW2yL
 VRMyEzX3rtI3AzFDmpEoieqQs+OM4vdHNbrfFI1xc+KCUe24tFs4txQdgVSZ/xEgnTt4
 DILHu4aQOAYeUVzg78goPgKzjsI8hgy9v2uvlkhKhV7DqeEQsD71K3vHveJJUWD/DILe
 nm23IVpDpCvSLIQkyWZHCioIKc+MJHcGMok5lsVzqiQYE/FlbeuAeXY86uBxJypURfEe
 Zwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796869724; x=1797474524;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lehbCb/sZEZtYOj1zfTyj0s9Ty34u1tA5KMzQrJd2W8=;
 b=njZZAMNTaOa+g/uTxhOLhvVVY2cuucBa3JMh26eMFs4kY6zEv832r69jcxzT5hwgit
 DEUMUEBMP0DAmZcjN65FjCjnUBfCb8icj9JgzW1k8L+N5O/h1hR31PmJFDKG7eHeXBaK
 tm6du+Seyqo0jQVThY8CIKCWmNV5pclBVkd5gF5brunt6D7/ImOxKKLSw2hmyqC0CfQ6
 +bV+3elhjPCdyW1vNORqJ7w74uGAuYwq9S7Mr8ZxRqfECEUvAZZHx4XoJTShUKufmy9F
 KAR7NEMvLizBMj3tgZNJY242sXTourNCudY1GPflFtoHYSipNq5J/BHe2iO8qg/fxWim
 dYPA==
X-Forwarded-Encrypted: i=1;
 AL+hErG3toauApMqsxBKJgrDYLjclFdLLV897IoXIgR8Au9isBT57p+p9GAsB3Q9V27f507XxeXsxrs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGkB4nSi4ROepM1QBqAh0Qf2RigCQr5YXRzpzhf4EB8aNuuBTB9
 0Fl9KTyEkolbzaXkhaFZqfsnNR5bFuFk3feB++23lKyACRzJk6X8vBIZvpiz+1N9
X-Gm-Gg: AZFdTZf6A2cj90rUXGohmIVdYH4J3tX7aUG9p9+bhD1Xg885vuI1BR9w0KBzuNC0bh6
 HhgyIfyZHjAbxsRh3ltt9PgWNSldGVYprLyIsL4Oa/Kh8kgpAaIMK2+fOxAJXsmDgorZ+rbyv47
 sg8wrloPNM0h17fH0wWQOJp+H7eajtJGnwFDIBspKssj0ew0qEc92LUqkQiCxBdZJd9jHM+nOYw
 2Tv7dicqEJax5DD78AC2Usg8WeloU1f0tLicremc7DFZr+vGbLUPwB8fJm+p4xuz70tgJYqibGR
 YqogbXF1OMRa/SNkcI70CHVip8KLnsvyU2bUUYQ8dDEmzbNw5/p3DKtmuCi5A+gQxPRtua6CD+7
 aGK2NA85BepYk4bhNiPAgJRz2Y0q66PmVcg3NpLLDxcW5eu2+YBufcDxuK4jF8QjAX5yRhpIw+5
 cDKiCf/eZprufgBzb2U1z2Y/3Hx3i4pLZQnPZjHnraCrT4rLIlJfegg1p5m9ghCgadNqOvHxUaB
 wenTfusOmdwuzUw5Gq/t693zMEprQBCbW/r7Pj0KNQSYVnZegEXwjdpQpr/iryWTvFoOnL4bykV
 tZjml7TldLcrmVQPxHynkdk01T6ghTA1tAfv4bBFaphLZwQXnyL28Ql0tVTaois+PO+je77f6i0
 =
X-Received: by 2002:a05:7300:8803:b0:36f:2e77:93e2 with SMTP id
 5a478bee46e88-389bc61cfd3mr4852627eec.28.1796869724114; 
 Wed, 09 Dec 2026 18:28:44 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef98e94sm12111531eec.20.2026.12.09.18.28.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:28:43 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bin Meng <bmeng.cn@gmail.com>, Quentin Schulz <u-boot@0leil.net>,
 Tom Rini <trini@konsulko.com>, Denis Mukhin <dmukhin@ford.com>,
 Oleg Kombarov <ok563595@gmail.com>, u-boot@lists.u-boot-project.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 0/2] Stop the NVMe and its Rockchip PCIe port before the OS
 starts
Date: Thu, 10 Dec 2026 02:28:24 +0000
Message-ID: <20261210022826.1439274-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Once U-Boot has read from an NVMe disk on an RK3588, Linux may not get
it back: on a YourLand CodeBook (RK3588 laptop; its NVMe a MAXIO
MAP1202, PCI 1f03:1202), Linux gives up after 128 s with "Device not
ready; aborting initialisation, CSTS=0x0", and an extlinux boot from the
disk never finds its root file system.

Patch 1 gives the PCI NVMe driver a remove, run before the OS, as
apple_nvme has: the controller shut down, bus mastering off. Patch 2
does the same for the Rockchip DesignWare PCIe port: #PERST held, clocks
and PHY off, and the slot's supply off, so the OS starts the device from
power-on.

Tested on the CodeBook, v2027.01-rc4 with its board support (not in
mainline yet), mainline TF-A v2.16.0, U-Boot run from RAM. Each build
ran "pci enum; nvme scan; nvme read 0x10000000 0 0x800", then booted
Linux 7.4-rc6 from the eMMC:

  U-Boot             Linux's NVMe                 ready at  unsafe shutdowns
  rc4                lost (-ENODEV after 128 s)   -         -
  + patch 1          lost, the same               -         -
  + patch 2          found                        1.56 s    +1 each boot
  + patches 1 and 2  found                        0.69 s    +0

(unsafe shutdowns: the drive's SMART log.) So patch 2 is the fix, and
patch 1 makes its power-off a clean shutdown.

Build-tested: rock5b-rk3588, quartz64-a-rk3566, qemu_arm64.

Related, both still open: Denis Mukhin's "few fixes for NVMe and block
devices" (v3, July) exports nvme_shutdown() for a board's
board_quiesce_devices(); patch 1 does it in the driver for every PCI
NVMe, which may make that export unnecessary for PCI. Oleg Kombarov's
"pci: pcie_dw_rockchip: add PCIe reset configuration delay" (August)
fixes another hang, in U-Boot's own scan, with the same controller on
an Orange Pi 5.

Weihong Guan (2):
  nvme: pci: shut the controller down before the OS starts
  pci: pcie_dw_rockchip: stop the port before the OS starts

 drivers/nvme/nvme_pci.c        | 12 ++++++++++++
 drivers/pci/pcie_dw_rockchip.c | 29 +++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)

-- 
2.47.3

