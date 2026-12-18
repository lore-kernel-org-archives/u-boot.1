Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86643606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QWTzp9wN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A997606EB;
	Fri, 18 Dec 2026 18:25:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RVQlxLZqEN8W; Fri, 18 Dec 2026 18:25:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 570B2606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797618323;
	b=B26rlHtOaygUkCF8tm36Ae0b0EbL68R8R4QeEw1WwvqUDqIqrjRbZ2orS3e7ZvtUUED7
	 ZnR1Rr/A3ZYFkPWpsN8Aj6XsIAGBr0GpEenQSD/7b+TQHxm896CGKwkymUvJapLjougTr
	 AfiCBMx49oZn4Tf2geb5monQi13BUkS0ZILflmmtdHLcMrlbFYH8Nac/EUYvbupHrZlT/
	 8156w7VfAs/iNAx3L6kcqpJdPIvqUpwOW8vmqeGvGvPeNtuJtLuVKyqPr03ZofPNtkiBW
	 qwhOR9SLrPKLAulyZLnqGp9jvl17c6HaeIcvoeD8yZYgvBWOISxTNlKYMLemAxKAO0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797618323;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Fc6O3Z8es8z9kHYGJPeAEORhUUwSwdTDsTB+/7U7HTw=;
	b=IalA8ugmlh/WssW3LE3oP6MiQWgHgpkYJASFdwUp94oqiExAxN2SYNsPVAzaPp9Q73CK
	 oGjOP3PWZx/uVW5CUcCsKWLjtSjVeDixZrlwDpMymU7Y4dfuuojwMYgOCRDChK43dsZsn
	 +xFA88oznuQDxyfBUW8Es1zKlhEVEouki3uVS8b23gG/7gnFCSny1CGii4BK3XlNsBKrF
	 azmzjAO1ipuqnZunkMTvKAOLnbG0HFKZ/gyjPT0AApMnmvP7HzKiJLBxV+S/Wx3jbmfZF
	 YVhwE5/x1ePhkfrmUQLC9lXjGNhReYVXr+wlsrvQdunHV4hnmlcah4nlRZxp6nx+hgA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797618323;
	bh=Fc6O3Z8es8z9kHYGJPeAEORhUUwSwdTDsTB+/7U7HTw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QWTzp9wNXBsgc8WlkRlIt8tReYtOLIpX0c5va3AQCkqFwX+GJhrafso0bkEhuBbJR
	 TSML0/8mPg3heVbjpGSewHLYx5ivTJUYGfPP23Gb+hHscggxUxPcNGdxmqzCmJ2M2R
	 A0eqrmcfbNG6sgZQe4kF40rCdjeQlqmT0rJqDVLCL+NfYZEbMNuCP6tiN7jiKaYEyB
	 Iobik9viXh35KtNEE5QY8lLH2Fz89r54dZ5Uux7u4ylHvM2eXWA+Nmi5XxE3X/knEy
	 6mZ+U2PG1jzY8aSUaw5HyPxofMKIQAi2tE4DDF10dihIOdS9xljzbcl58i24CLQfn6
	 T4ZtrDS7L7ucA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 570B2606B3;
	Fri, 18 Dec 2026 18:25:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id ACD1C169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:16:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E4B8820D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:16:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P7CIOUBlfAUR for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:16:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A47D82092
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2A47D82092
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:16:45 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:8c57:e96d:5dc9:5eb4]
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xecV3-00Akva-2u;
 Fri, 18 Dec 2026 19:16:13 +0100
Message-ID: <56845cc9-4650-41e8-93cf-8e38dd23dd7d@phrozen.org>
Date: Fri, 18 Dec 2026 19:16:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/16] arm: add the DSP Group DVF99 and the Grandstream
 HT813
To: Tom Rini <trini@konsulko.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Vignesh R <vigneshr@ti.com>,
 Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>, Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>, David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>, James Hilliard
 <james.hilliard1@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
References: <20261218132859.1113365-1-john@phrozen.org>
 <20261218175013.GO3263933@bill-the-cat>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <20261218175013.GO3263933@bill-the-cat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 18:25:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18.12.26 18:50, Tom Rini wrote:
> On Fri, Dec 18, 2026 at 02:28:43PM +0100, John Crispin wrote:
> 
>> This series adds the DSP Group DVF99, an ARM926EJ-S SoC for IP phones
>> and analogue telephone adapters, and a first board, the Grandstream
>> HT813. The vendor ships U-Boot 2012.04.01 with a first stage of its
>> own. This series uses neither: after the mask ROM, all code is U-Boot.
>>
>> The mask ROM reads an image from offset 0 of the SPI NOR flash, or
>> from XMODEM if the flash holds no valid image. The image has a header
>> with the size and the CRC32 of the payload, and the payload can have
>> at most 15764 bytes. The SPL is that payload. It uses the SPL
>> framework without driver model, starts the PLLs and the SDRAM, and
>> loads U-Boot with the read and XMODEM functions that the ROM exports.
>> U-Boot carries the same header. Patch 13 adds it as the mkimage type
>> "dspgimage", and binman writes the two files of the board.
>>
>> The drivers are clk, reset, sysreset, serial, pinctrl with GPIO and a
>> spi-mem driver for the QSPI controller. The timer is an SP804; patches
>> 1 and 2 fix two defects of that driver that this board shows.
> 
> Very interesting. I see this is adding docs which is good, and I'll give
> everything else a quick look over.
> 
>> No device tree and no bindings exist for this SoC, so the series adds
>> a dtsi with the nodes that U-Boot uses and text bindings for them.
>> Support for the board in OpenWrt is ready and I will push it to
>> OpenWrt.
> 
> So what are the future plans for the device tree and bindings? They
> can't just top at U-Boot, they need to be pushed up to the kernel.
> Thanks!
> 

I have various Snom and grandstream devices already working and can make voip and xmpp calls.

most devices are uboot locked and have no serial output, while trying to SPI-NOR clamp a device to dump the flash I somehow destroyed the flash and found that the SoC has a bootrom that accepts xmodem upload.

so now using the oldest trick int he book short pin 5 and 6 on spi-nor or 2 and 3 on parallel-nor during power-on and you get xmodem

I know that upstream has been dropping some older armv9 targets so I am not sure if they will accept this target but I can try

I plan to upstream this to OpenWrt shortly for a start

	John

