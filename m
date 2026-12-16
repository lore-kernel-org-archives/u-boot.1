Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAD7606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=otItq4/3;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oCPyS4z2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06F694104E;
	Wed, 16 Dec 2026 15:20:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fvy0QXyc5RaI; Wed, 16 Dec 2026 15:20:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EDB204104B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797434458;
	b=iRera6ACWR08yb3CuIGB+HHB0Ka5ufHSePZE519K0jM+lcmHR0MyVXEIfFoHvewd4w6B
	 4NjbX3r2896hBbPWn+oCf6KRLTyZkwUHJs7idyB8pYKtFf09eZhdPZtojPjoUB2ilBIMo
	 6t75ejEH/9Kx/ZyjyX61zQti+UmRxtceg+NpW4+K9mWdVA3BWBVZL14YoiuRKzyuTlQ2H
	 og9KfTA56nWxqy2Kp1Qv7uVwFAEPxf7QnjIbEk/Z/X4rwo3DfwrAhGroey8AzG7fnVCKc
	 AApjVNi1/Fw7sVjzyl7/Mxaj84wVLMO3S16eDXiHzv/VYlTdZSzzQAMqEjJK+pQD8bQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=a9hPapPgp8ag0bCBz8NqKMvk94tZBEFIXX5xrm2Nf54=;
	b=q5miy5Z51ITigG//KWi+zWNeBq3rMBBg0AyDCUST5f8ESs9qjLXJAcdscId1z+7cGcGo
	 mTSTxhLHO0ogeEx/DW+LRN2o5jDCQLI/h62FGUWocMpc9AIRDAR500XmwFHahI2po+VO8
	 XZMsjZTn8apTRpywSBu0HtAxgOn58CWS+DXsgb5ndqwczOu71htS+EEwC42xuOP0cGWgv
	 7RIXcj4FkdC+CnTshxk0IwmoVH2Xb+tVB5WkDpzZ2NJE9vvmKaboiBFS/8E400fVIODcT
	 xQo1iwaxaxB6y4LqLxMsSKvX5Qb8alwB7rMv1rQyjxUSWKM9I44NxcFm90BpG+gbyrg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797434458;
	bh=a9hPapPgp8ag0bCBz8NqKMvk94tZBEFIXX5xrm2Nf54=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=otItq4/3KL47X9IM0/ZULjm6/OEtAkiUrkAymyrWHvF8RXcAW5B4LFF27C1RfRyhY
	 vPH26z1BmB3UK+BsVh/N2EjNC4DgNkkymQGoNsTKdcym7heEiLn8B9sX/bIYJMTSxa
	 b3a67uUNYFdYdloQ1sdncXWd755BCMw7/lkYWtabNWHVCW21JBSPaSyrRYSjI6xDM6
	 mNnKJ0WMrDXPSBw/uexTTag9z1IEV66F5LLB6PnZwKOyyZDEZ4JQXb5u5HEF1TX9F/
	 tI/h8cfIs/5ktrMaIwKjYNLA2kJe4WXnk58+Iw1MMUKtGwMkIpQzx7/GRiEjgoRhA/
	 u1f8hey2DpBUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EDB204104B;
	Wed, 16 Dec 2026 15:20:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EB9F2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8530B60B14
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z0FpFOoDwi93 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7813660AD7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=oCPyS4z2
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7813660AD7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:49 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso18343815e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797434448; x=1798039248;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a9hPapPgp8ag0bCBz8NqKMvk94tZBEFIXX5xrm2Nf54=;
 b=oCPyS4z2Nz2qWbPQ/td+K76OulOV+qxwHwlTcfydQTKetJVtTreHyInRjTu1rSdwzB
 wTa6i2LYYEGPJeeMW4D2GDvURW2rF/7LXcHi+I++Ju6PUiX8lF3ilRL4xaBEUq9xHLVK
 iktMLwE5qH8LsvyAso2wjBGCOTxui2z8n45UAenEJa6rQa4bUiVJD5R8Y817xW4/2Lio
 luDIHAQBGEEqxaWYRXHvnJVMPajTog4iccQwt8RPpGCjIP/5O2Tqmb5rP3V8rTqU/faO
 Di7p6eeb7sLut6e9w+gCg6ImY+QsIAZGRqKW89FZGmGFUZD4Ld5Kd8O+2Xm068dAzaGF
 QwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434448; x=1798039248;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a9hPapPgp8ag0bCBz8NqKMvk94tZBEFIXX5xrm2Nf54=;
 b=B/uBWVDJ5kefnrD4RkBJyTHfk9zuS3OsgkG4zJUxCuzPO91aNvXHbLmKFDfG4D+UeY
 Xv0KxhYn+ADsPybRplDUM4CtgIS6tclafrn68tyJbFr5z1hXmzmqniBsfOAl0YYBbu4G
 uYCz9BFVEWUKrGZ57w5qR1nQlutPus29Zk8PKMKjDfUk21UQ9deaTU9X4EtKW5K3UUdC
 Ql6GhqjcM48liS8oCT3NU8qWZLyvHTvDlbcbjj+vr/9v2IYxZvAWl/9goJnMXuNQq3Lt
 aSiAGHGzKxT3B9Ikyun3fvzB68LD8ufia88QeXlq58MnMgLMDTTPYbX4QeYBgsy7FP0N
 ffvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHjh9SUDFfBlG0NvRpTUS0UBmceDL+bCDC7UzOVfiGxZdr9iHFeZEW/bfDzJMc8E+03KPri0NQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGUpV5UsWIEs22oD65+coi6JGUUojqYIXDEJxAFJkvn4MZdzOSx
 v8LipzmckaKx/OwfCHu9LaG6AUtlu8WvZccA8Qpz2nZ22JPUL0+0pyzkbEWtx8d5N00=
X-Gm-Gg: AZFdTZfZuLg3GVEx/TgJ7sCA135O2hYSsGISEGGY4uPfUwGEAMPnTSG2TXph4TIVBjv
 2oQRtwJB0gAhE2n0CBGsSowSZTUEpVRfHEJc+KRL4bQPVAPsXO7vYCcJYLt+HuoHWBzBh3oPtAO
 lMjrFovS3Im46EbH1yY68f9frH2uxcmplc8qL0DJR9LUAVnFFezA2GcfonwJxh0GIhjd7UGBnb+
 IcK2rx4xplNVttLMtwKYXMCl5MVbNU7M+XxPPbUQlJ8aW1/mlDOYsNLccaJpKNcAkuY8XWf46cz
 xxQJpMjXTZPQZdwCItVBLztd/mcYQ2b3vItNQ7rlimhmFOl+bLYdnHEUNYSbxlLloFIUyJX+KBf
 /boL05uBuVxSEWTiCpFKP/xzviIpcGYdeyuCu1E2bjBXty6B4iXCxWVVhrwBwFkkUCuTZxmKlGd
 wCTncP+3FZqRM/SQJe09WmHV/gpSSnGfgzXMX2CqQnSvuFnmj3Ro/rWjcD3FP8aqXs06wi8rEZk
 zkIpM64mNqrEZQRxTf5BIf5jBRKwgc5VVmEAXmK/XzL+r4Ref6eAZ3smkgCkO3XD/DWNbupfCI/
 dXi0VOXKl0yuk3J6f2WquSmWB9aSf15OzNvUaentMgSNueiD6F9Mbx/MIGvj6XGE75ver94=
X-Received: by 2002:a05:600d:3:b0:4bc:309d:86a8 with SMTP id
 5b1f17b1804b1-4bd92d2a958mr43614895e9.9.1797434447719; 
 Wed, 16 Dec 2026 07:20:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm216739045e9.15.2026.12.16.07.20.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:20:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Bin Meng <bmeng.cn@gmail.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Denis Mukhin <dmukhin@ford.com>, 
 Oleg Kombarov <ok563595@gmail.com>, u-boot@lists.u-boot-project.org
In-Reply-To: <20261210022826.1439274-1-weihong.guan@gmail.com>
References: <20261210022826.1439274-1-weihong.guan@gmail.com>
Subject: Re: (subset) [PATCH 0/2] Stop the NVMe and its Rockchip PCIe port
 before the OS starts
Message-Id: <179743444718.2407626.6680197350418425166.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:20:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 10 Dec 2026 02:28:24 +0000, Weihong Guan wrote:
> Once U-Boot has read from an NVMe disk on an RK3588, Linux may not get
> it back: on a YourLand CodeBook (RK3588 laptop; its NVMe a MAXIO
> MAP1202, PCI 1f03:1202), Linux gives up after 128 s with "Device not
> ready; aborting initialisation, CSTS=0x0", and an extlinux boot from the
> disk never finds its root file system.
> 
> Patch 1 gives the PCI NVMe driver a remove, run before the OS, as
> apple_nvme has: the controller shut down, bus mastering off. Patch 2
> does the same for the Rockchip DesignWare PCIe port: #PERST held, clocks
> and PHY off, and the slot's supply off, so the OS starts the device from
> power-on.
> 
> [...]

Thanks, Applied to https://source.denx.de/u-boot/custodians/u-boot-ufs (u-boot-pci-next)

[2/2] pci: pcie_dw_rockchip: stop the port before the OS starts
      https://source.denx.de/u-boot/custodians/u-boot-ufs/-/commit/fed1f7b43b94b3a35cbb89c83ff2ceed4513f6a0

-- 
Neil

