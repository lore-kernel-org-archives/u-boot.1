Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E5E606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 13:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y0IYcga0;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=RvH2JNmH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A4B7810C9;
	Sun, 20 Dec 2026 13:38:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vXKocD6Jk9_z; Sun, 20 Dec 2026 13:38:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DA1CD810B1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797773882;
	b=sd3L/IDaMkPf37VFY/Bs5h3Lv74L2evcQ0dYssUIMRVwi4SgOmTgvCa8eJ1LmSqy4ZSW
	 kMdr+q021BfGqAhV/5IMmtfaUclUyK09WXtzxly6KnP42AwzYI3FFuqUkThuQmHr+aYoo
	 tLhXA4sNvrg1TF9fY580NAs73PqMh2Y9hIhSKQAR5KyKs5Rml01jMGgLj+dae2/sJmW+l
	 hs8evJV5SLlanWiD9gw30NWvZI4AD3PojnaaYjedAiUAtCNQZwyTGTIZs+9EYOadWLubZ
	 CYa9xMeE+O3pG0kV7FX4GGEIB0DW9yHQbgvTtLkbl7AR18qrGBPsuagKBuWMe+/rj5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773882;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:Subject:Date:X-OQ-MSGID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=x/2BRyhrPT15YLN/kYsCJkdWQzd4RyDE6VBTP/tXRG0=;
	b=qYWCkkDDNujd/5NuVa0ga4BME/Qid8fpUbLMLORGzcxWzH55sbUP2DDPeQGFTF0oh4U5
	 HjbOtsjLZhWSH5oh4nvfw/vM5O2js6NyES1U4eofmM0KC5IS19HwA+U8nduQDN/I6l58I
	 1ztJjr+kfpJfUqogW/K0LAQOw/NudprCA0N8G3eTWSXyB1aRNnjs6FH17R5bt5MzjrByn
	 1BBpYflpGv77H0gZHdtOj6dH8/scbHmZQP3tLFf85DJ/tQfFpUYvwPBujih9keoAe6Qsb
	 t8BA8lOpmN9QnRWjVmwIv7aO886dBZY0eCJuK/fLSZlYitMNQBzWooRAjj0NWl3OWQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797773882;
	bh=x/2BRyhrPT15YLN/kYsCJkdWQzd4RyDE6VBTP/tXRG0=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Y0IYcga0gFtp029PfwzhltV5c8rQnpKtwwF7CsF9zhy134VSzvreLid8Tz//0whHF
	 LKlMPfriyO7hyVpEvApBYRu+Z/3zCN9TD+byZ1tQHmy7B9G7L1YcUkvL0mOG0t68jX
	 zF4UmioeAYqSZixXwsTiNpBJIhqzr58HzUQkT3Cep12uJA2UiKUYPmXzYsLeOHQ89j
	 vlHgj2/KzqEViPBZMy5FYJ8eBIOi05bgAZpx77biJJzpcLy2Cmw3SefjJgzEqqcdWB
	 AXEMSfoKMsycCkXuhZSIvBWS/1DbGAsmOh7JZwER0zSHcipjMsRiOLlX4ltmye8iF1
	 xFur05Wvtl7Zg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DA1CD810B1;
	Sun, 20 Dec 2026 13:38:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 00392D3
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:38:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E6ACB60633
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:38:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MMTK3NA80Pz3 for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 13:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D74B66060B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=203.205.221.202
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=203.205.221.202;
 helo=out203-205-221-202.mail.qq.com; envelope-from=fragrantorchid@foxmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256
 header.s=s201512 header.b=RvH2JNmH
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com
 [203.205.221.202])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D74B66060B
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1797773866;
 bh=x/2BRyhrPT15YLN/kYsCJkdWQzd4RyDE6VBTP/tXRG0=;
 h=From:Subject:Date:To:Cc;
 b=RvH2JNmHZY0A+RRtn4PX6oS3TUmnnakclfYB8NyAmw+IOQouMC7CxWL7h0Mtr0Unr
 2mYtmuYBxb6C8dIk7EGFDmLSQkhC5tOIPnrhpR6MHVxNM8V4N4t0bX/Cyl9xYkm4qV
 t+V06c3TBp76FLCrT1REHsKZQxtqUHEKN7nYb87I=
Received: from [127.0.0.1] ([223.73.111.24])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id 96C9A042; Sun, 20 Dec 2026 21:37:44 +0800
X-QQ-mid: xmsmtpt1797773864t4v23iahe
Message-ID: <tencent_13A31C56DA09EED050A7703DE7F76918C409@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5JjDsorn2p5Aa71z+K8S54RkFWVlx+m6TRGqmiKdjoKfCZSrs8v
 GbCqIZkNzSaxObpnVv35yQNO5QA970JJEWqnL0WOBo/8lZXkXm2ck8BTv7o9IvQtR+RX+BrIxnwN
 1RSBA9our9FQZjmAPxPRLyI7Y5oez3ZfPiLsnMjSj9nFKS1vaUTBlvtnOmRjjL7ju9B2EeoE4NL+
 8wYeJjhT1hKlOEuVqwCr7QKUbdXphDm5eOaowzQ3aUlmdeNzpgduej+4J2bQevx4BC3KlvhGV2M5
 AD0D4vsO03v/pDNst9vjgvNFYQhj0N5GkdoaySzHQawfGTVmaBsAFz68oJNTaw0fEI3z+owgl8TB
 ZvCqbwbGwQxE4aLPCiuJaltt+n6sc9HAW0AlUFDWHf6ycvkLQ41/ZnVeOUK7lyS6aQVpMR4Gsp6J
 NO7iTQR0S7mKM3dvuebuqEK+uaQ/e/RLBqiRa0IXILPvum5VqmVXhmRsGahAVktzPeGuT/36g84M
 oDMPWkSVCDYYQ83S8S4ZPHqFLvYuzHb7pQOaT4Dq+ZyAzPH5BAABz0xI/MtI6CNobwLvsydGm5L7
 AyAOMMNmw0Vp3iyoO3WqN8cdhPqqpio8PJ58ae47aLwl1a0xdYuwhXR1vVJyX7OU4KDnfM7mS9/t
 4ST54Y3gCaQiKTNgADCTjnrk14KqrOwMvNiFnJjmqsTp62UYNlKVhk03Z7A7guYmAVy3COLbQAMB
 mzZP0WOLZ3PBHZTmxN55aXt/HPx9bPCvJq+stpdLQnqm/t7VYdJW1cDcXVLTZyj2QXfjyX8fUghl
 oRvJgcSOS688Y+MveCDNH3kduh/8GIuk6JtVN/pX3vmo+W2mtKij/q01DTrRl/6pQr1NuvKnqLcD
 T6J4TybpckFFCaK8CQTuA3jKtoor/T/v2Y4C9XWZZjIAP93zTMlueVn8VM/XnuigO5xAdqF/Rvni
 ZVVFPmzA+kOYVuGwkHr2mj0CiHd7OPP5bYs2NgvAjqK9rc8iO6oZLPesVEeAOtk53G/9PYjECkVJ
 qhmAMUq6ILIDKhTg2aYpB3tDusHu0hcEjj6XtIJTsq6FsySfQy4LZ0j/4zixSKFFoyC0+k1LhtsI
 Ih/t5d
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Xuechao Han <fragrantorchid@foxmail.com>
Subject: [PATCH v4 0/2] board: rockchip: LCKFB TaishanPi 3M support and
 cd-gpios card detect
Date: Sun, 20 Dec 2026 21:37:40 +0800
X-OQ-MSGID: <20261220-lckfb-tspi-3m-v4-0-f134bac7d9cd@foxmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACTaJ2sC/x3M3w6CIByG4VtpHEf78SeBjsrkKpprRZisRAXma
 s57jzx8vu17ZxRtcDaiw2ZGwU4uut5n8O0Gmfbmnxa7RzaiQAtCKMdv82ruOMXBYdZhAMmNIIp
 xJVD+DME27rP2LnV262Lqw3fNT+y/omS9sT5dJRRSwplzRSoK1UkLrSvYE1YKUEoLWoI6juPO9
 B2ql2X5AfppmISrAAAA
X-Change-ID: 20261124-lckfb-tspi-3m-0084c7193497
To: u-boot@lists.u-boot-project.org
Cc: Kever Yang <kever.yang@rock-chips.com>,
 Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>,
 Simon Glass <sjg@chromium.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.14.2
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HELO_STATIC_HOST,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v4:
- address review comments from Peng Fan:
  * print a debug message when no cd-gpios is used instead of reporting
    the card as present silently
  * put the gpio_request_by_name() call on a single line
  * drop the get_cd() kernel-doc note about the MMC core fallback
- drop the explicit CONFIG_BOOTMETH_EFI_BOOTMGR=y from the defconfig, it
  is the default
- Link to v3: https://lore.kernel.org/r/tencent_806880C4491D20DAE7EED0513B7099E72B09@qq.com

Changes in v3:
 - split the board support and the MMC changes into two patches
 - correct the v1/v2 explanation: cd-gpios support is not needed for the
   SD card to work

The LCKFB TaishanPi 3M is an RK3576 based board.  Patch 1/2 adds the
board support, including keeping the board defined card detect pin group
in the SPL device tree, and patch 2/2 makes the DesignWare MMC driver
honour the cd-gpios card detect pin that the board device tree describes.

Correction to the earlier versions: v1/v2 claimed that the missing
cd-gpios support made the SD card fail to switch to 4-bit mode, and
worked around it by remuxing the card detect pin in the U-Boot device
tree.  That was a wrong attribution.  The 4-bit failures were caused by
force_jtag exposing the JTAG signals on SDMMC0_DAT2/DAT3 (GPIO2_A2/A3);
the mainline SPL clears force_jtag through
CONFIG_ROCKCHIP_DISABLE_FORCE_JTAG, and with that in place the card runs
at 4-bit / 50 MHz regardless of how card detection is handled.  cd-gpios
support is only needed for correct card presence reporting, which is
what patch 2/2 adds.

Note on the author address: it changed from
220110626hanxuechao@alu.hit.edu.cn to fragrantorchid@foxmail.com
because the SMTP service for the old address is no longer available.
It is the same person.

Testing: LCKFB TaishanPi 3M with the mainline U-Boot SPL and U-Boot
proper; the card is detected through GPIO0_A7, 'mmc dev 1' reports it at
4-bit / 50 MHz, and an empty slot reports "no card present".

Signed-off-by: Xuechao Han <fragrantorchid@foxmail.com>
---
Xuechao Han (2):
      board: rockchip: Add LCKFB TaishanPi 3M
      mmc: dw_mmc: support the cd-gpios card detect pin

 arch/arm/dts/rk3576-lckfb-tspi-3m-u-boot.dtsi |  8 ++++
 arch/arm/mach-rockchip/rk3576/MAINTAINERS     |  6 +++
 configs/lckfb-tspi-3m-rk3576_defconfig        | 63 +++++++++++++++++++++++++++
 doc/board/rockchip/rockchip.rst               |  1 +
 drivers/mmc/dw_mmc.c                          | 12 +++++
 drivers/mmc/rockchip_dw_mmc.c                 | 38 ++++++++++++++++
 include/dwmmc.h                               | 12 +++++
 7 files changed, 140 insertions(+)
---
base-commit: feb8913982e4462c01fd914271f92254a25dc101
change-id: 20261124-lckfb-tspi-3m-0084c7193497

Best regards,
-- 
Xuechao Han <fragrantorchid@foxmail.com>

