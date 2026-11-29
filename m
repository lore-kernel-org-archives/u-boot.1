Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453D4606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cUrlertE;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ngLM9DyV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E3FD405AB;
	Mon, 30 Nov 2026 07:17:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zvKij0cHQJci; Mon, 30 Nov 2026 07:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C6C3B405A6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023064;
	b=W0+rtGagawCSanBXAuL1tSC4rs9PR5fFjupckQ4vp692Gsr8POq2y9ObOGBx0+Laeb6I
	 8Bd29upFG298JmxMUytKlBfIczGbzcL/Y+GD3sC+4fnabn4MnI6V6yXODJgyPOChogmOI
	 948Od3Vtr5b4nEFFMzY/1S7V7tzQ/DoxzP439J6WIx4QaareoMvBrznYOqk8KYbPxKDnW
	 lv+LIcHlF87AS9Z8eqNmlXv3aZM/KT8xK9Q3Vz6G7ZmroXDIQa8pV74D6Ndk1CDYnfUWJ
	 ax8c71g/wW5EFDSzv717/Izo1DLyX4K21MfYza1fLTA3gDq+4sHmaVvmmz2gmgQ16uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=K5Fp6l4B1lEp56HpLGAWLiKa8DBh4q7RTeFBeBe9Mug=;
	b=CwuGIhtLXtTRGtXloCFJf7y/7B3ogd22eEz00d5IN/iGQ0plTwe2Q9XdS00cozi7Y4HB
	 LXBPowyHKonS1BvuzPYdyD2P+/maYy3wUUk+K0wC3PONsbBQjeAX4h4DOH02SeiIqN1Pt
	 it9gywWKCrloRvOJncEiHmzbevwa3SbbtAjIaWd7yYDsQyNiXkD8MKMLXeafPxYPta3zf
	 AIptNKvobTIM0sGydADuGHYcqjbfFfTBnCMq4mFOsTiQGwL7eeUvpnqXhb9BaJX007iFr
	 hUub/yilJ7X+aYzuq2XP81AJpIaF3eyyQYu21frWCHxnLz3vM8jcypyZwjRGi3CJRdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ngLM9DyV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023064;
	bh=K5Fp6l4B1lEp56HpLGAWLiKa8DBh4q7RTeFBeBe9Mug=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cUrlertELGpOQ8psIEmRzV+FDbWQBjEKpI+MNU+YHbToHXqnjMZU1D3xcRzlDfHH1
	 tNYo5IPm/Clqe82w5/V9/137cVwEs5XJdkAL0fslOEvR+g+C6s+A8vcBaACH3Poi6p
	 xkG6rXS0W+9TlrEpq9LPfi9e6cgjFenc66RW8Gk05zqggQ/bjycxwLB7slH6OMEW2z
	 lOquVDc+X+ywi69FnVJHWuq3xAAQEcFx8wTnhlbGUTF0lyuDjqykiKWQ7RAsMmiKFG
	 O+FW92e9nwc2ZWmw8a22C8EE8mfN6drTvAITvRwPiMaUIKXLMYr7EjdjUosVBrV0Bv
	 whma803d7w34Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6C3B405A6;
	Mon, 30 Nov 2026 07:17:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 460FF26D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 36A78405DD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xbc1vym5Pf0N for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 07:15:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D9E24405DA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=203.205.221.240
X-Greylist: delayed 67 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 29 Nov 2026 07:15:09 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256
 header.s=s201512 header.b=ngLM9DyV
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=203.205.221.240;
 helo=out203-205-221-240.mail.qq.com; envelope-from=daabu@qq.com;
 receiver=<UNKNOWN> 
Received: from out203-205-221-240.mail.qq.com (out203-205-221-240.mail.qq.com
 [203.205.221.240])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D9E24405DA
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795936506; bh=K5Fp6l4B1lEp56HpLGAWLiKa8DBh4q7RTeFBeBe9Mug=;
 h=From:To:Cc:Subject:Date;
 b=ngLM9DyVNYeYuaxbDN8rttSmp4VuImfFqtxNBqa6AwHzG0qqzrCX3nrJ4kJE2VEXN
 1KWF4pec7BKrQzL5DStvTdTt/jATnLasvRm9qVSxQEvpAosxcKb9ZxRVaczIWoBo6+
 ERQltjSQ2PqFRkEBFjJwynBj9yltRHtSGY1/BQbc=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 373138CF; Sun, 29 Nov 2026 15:13:51 +0800
X-QQ-mid: xmsmtpt1795936431tnd25bqad
Message-ID: <tencent_8B59B226D4E0898925565A46D7242F030407@qq.com>
X-QQ-XMAILINFO: MJ4KybnLgbTKTS34xU6EcoxddqbwC/P0Hh831UtOQnDIUSNI1sx2+mDM2td5dZ
 SuI1P1ir+piKDJycrE4ezPTLdkQ7p6JO17s3/eYVvRcQ74ESmpN+oR93GoIsxCdQ94eZ8qDFYoKE
 WhaArMW5XSCjbvE6PdR48zVXJWWAJ6igGo3oN+s9Df8mwC5KL2vygSk0kDzNreL+AayM5YtEnZqi
 il5ks8Ae/9Enj9TnPziwrE4kXPHmXVCOsgOKA691253ALWXpcfNZDfcT7MSvQncsHM+sqT9NUrte
 pxmw2OTOKdceenXyXSTzoeJXQUJJ4JV+baix6l6ZuBqk5pdqjgElJoVVm/M9YzV/rj9L3C6bcm3z
 LCAE+NBdDiscQumTzxP+VHxnlf8YYw6iEVGV2modFqM7HGQ317gaiUbKQvlvknFE944+WZAaJM0I
 ELlJDYHLsom9w5wX695fDVxYMKU2UWF2IRLhZ49W3Koi/Hk6Mtez0a51hzaXDXpJ6fHxyCOiImij
 2oSU5XmuoY0pZOF2sjN+vhImnzJPif0kH3bS6yg/ouAyxbyYvAwaVvw2YZRz0vRb0N4zIDJRO8Jb
 A664kJGZDquDLJWCSlT0zYYgBjbI9bT7e01lFhHk/t1E72NRwzqdG3CIwuVkTEya8VqadUnZRUYE
 Aydj255fFaV8tvuk9Jm+P5jg/qYYW5YCMtvdXQ3RukSP/0rG8uDyJfK6jJAZ5U46iFG+g7+IGiVt
 BqU+qA0tsBfcdEui7ILqC+ekNaZfu51rIrWMz9peN1SZU/2keNHLL5ZGWwVv53UclsBGxozmNiad
 nLrETZoYKVesuNE2MA9nZAwKj/UIfdxzkPcLm0sWeF4LGqAKRmBtcZ33SzZ3Z9fLS06GM8Vk3Ml/
 uT9wWGp/T4fbWoYcWcUxsZkamJAa1DALaZd4Vkak3GRLL5l2tTZIxiAjI/AEg2JqrWww8LuoiR22
 xYP0bL1/J/Vq86eV5/+D7OCOfZYg62XZqplcbHUgBAq2Kz98nPY6gM0O/mMkGhk5O6amSj4W0ozh
 6tI5MiWc1dYpFru9nqkmanPhIqKZ9bi2X9nOhA0jjyKg3qByA5
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Abduwaris Nurmemet <daabu@qq.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Simon Glass <sjg@chromium.org>,
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Subject: [PATCH 0/2] board: rockchip: add Sakura Pi RK3308B support
Date: Sun, 29 Nov 2026 15:13:48 +0800
X-OQ-MSGID: <20261129071350.4839-1-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HELO_STATIC_HOST,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this adds the missing U-Boot pieces for the Sakura Pi RK3308B, an
RK3308B board with 512 MiB of RAM, eMMC, an SD card slot and an AP6255
WiFi/BT module.  The board DTS is already in dts/upstream (synced from
Linux), so only the defconfig and the -u-boot.dtsi are missing.

The original support was written by Chiyuki Akatsuki for U-Boot
v2025.04 and carried in Armbian.  I refreshed it for v2026.10 and
tested it on hardware; Chiyuki reviewed the refresh and provided his
Signed-off-by (he is on Cc).

Changes since the original:

  - CONFIG_SYS_RELOC_GD_ENV_ADDR renamed to CONFIG_ENV_RELOC_GD_ENV_ADDR
  - u-boot,dm-pre-reloc replaced by bootph-all
  - chosen/spl-boot-order dropped (rk3308-u-boot.dtsi provides it)
  - board DTS no longer carried (synced from Linux)

Both patches were tested on hardware: the board boots from SD card and
eMMC, and the U-Boot console works at 1500000 baud.

Chiyuki Akatsuki (2):
  board: rockchip: add Sakura Pi RK3308B
  arm: dts: rockchip: add rk3308-sakurapi-rk3308b-u-boot.dtsi

-- 
2.47.3

