Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A006606A323
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O6RhipKA;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=al6m4iqi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B0A281F5A;
	Thu, 10 Dec 2026 09:30:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lpau-erqnTTi; Thu, 10 Dec 2026 09:30:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D77F281F5B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895008;
	b=HicMBKCj5hU2o93eQcT+s+9ScSZ6xBmhjpP7/+HZz5MHZCTlQYiRdEuAtR0ZYErCEV37
	 mVauxzLDDjTiQ5DTExs6apuSkNgHY8TDkGJqklrRKAI2ZIEhnh9JEdNbtZokFdAxtMm+K
	 65wb0fwEKlg5nwcr3tLLJAm/nOsjm2u65VVFsxybHB4hPoQVW/h85jmJb3aZOqZ3ku9VX
	 EfmzZuk+ONUgwI0A2FZm//wjsUHHgoWinbdlBGxm9CSzSfo8wAU/tWWUvB5334jqA7ISU
	 bY25IuUB7Tyn0pJJQMUfdnclmL5fivCK2vs288+gISJlZmxFO9bhoqJnAJ/NmbzpqZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wptUhh+kYHqZd/ILgdr0gmJavEJO0PhLfZJfoXIMEHM=;
	b=ssxMGOmDlF8yaez+ZbxrlA0agGSDaKyLa6iWcguSpj3QeHwm17s/0+4WF9JT0G9khoOb
	 jOxFqQ5Ei8q6aTzc+eyjZOORQ/Hjj21sUfubZeF9+evqCNfZeehOtwiMQVuoUjYxKAJTF
	 XcyQhBpAH8Il9Wxdx6fBNBPUn2dwNwgwmAJLpPvh3oVX6903x/jhHyENGyrzYcR1zfbhO
	 F2FVF70nlvg7MDZTbowl1dLq1Kujrjama7KYRmFDNO10/TeHZV8SCrBiHUhpIHWFlj3F1
	 a9d/9g/CfyI1sUTPMk16UY6vXRhevPQf8smtX8b2B2/EkQ6mOkMdLYCSr4TiX0nifcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796895008;
	bh=wptUhh+kYHqZd/ILgdr0gmJavEJO0PhLfZJfoXIMEHM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O6RhipKAr2JjmdHUDw4ULDxOZVujqw0vfQDT00muU90S7T/k3od95UNGzR7R4ZLM5
	 xAlifk7bUG53XZaDqkZZuyP/N0gk+B7TbaJu+i+9cEJyhiFyfyPHwXZHeKemZbLxJX
	 8B05sCCUyZ2viX5IFlUYviqx/0znpvuQq4cqfw+/3FS20sma5HTaYEPG68cTZLbwck
	 R+QpXvqN3YNAiNQiSxqlem0bgdhdTLs28RapICTmyx4lioT3E+4xXEQ/T6T2xOY0lq
	 JK5LATJiny8i0tXalR/A7FH/nqMfKekGC9AJDi/NDFpWrYaOPxiN2VbiYMRGjoLw4m
	 U9LTnzBq9IV9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D77F281F5B;
	Thu, 10 Dec 2026 09:30:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 116B2111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EB48440B57
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5hkeJbFWRSup for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:30:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2CB4D40B56
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=al6m4iqi
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com
 [IPv6:2607:f8b0:4864:20::62b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2CB4D40B56
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:04 +0000 (UTC)
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f04f61282dso2354375ad.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796895004; x=1797499804;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wptUhh+kYHqZd/ILgdr0gmJavEJO0PhLfZJfoXIMEHM=;
 b=al6m4iqi19NPkTQo1eCy1/JEV6zAs2iQifki7PNAwR2+IRm8eyOELMBjkt5UP02doB
 dNXoIr2wtGzSAJJ56w4z9mVwmvE2TcxrEnLTVA8aJtMXqsdL1pTl+QJQ3e4jZ/xDP1L9
 MOPnh03DGiNjkyZm95audCDrOp6Hpyisc29KjcXXE4TZvMfzLVyHDV5NibJgXLPFd/07
 OSk6zPLZiZgQQ4LjeLoLy0nHMz1HZDetv/GRFS9LOHIZ60y6MPr69c1cZFl33BFwPz3l
 5J+1TnK7/6NZUurSVNl8D2vrAz8PkEegLOv6pBEkOz7q0cbeYRcJTk0mzm+HLulp404r
 2rvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895004; x=1797499804;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wptUhh+kYHqZd/ILgdr0gmJavEJO0PhLfZJfoXIMEHM=;
 b=PW6kPQEM+iHpnkigb7XQYd3BWNBg01G0/bV/y2NcRFNN85PVDabPGQERCMN2ZV+U5D
 Mesmp+tgxinE5CKE+PVeg5qE31Q6TorBbnNm9uEWq5uAVn3jj9aDi2seQWnG496IoEBL
 AnF8gW0uZDqZWs0FW+lMfbegouj8DLJs0LE9tydfJdTlU/+Ed7haK0Mhnp/ncL5aCkky
 uw17eEDpfKxrNUypIwinOWjOuiJCMlNU/5u+KMY4VZ0UBU2YP26B0p2p/feqaw5G8gWQ
 G947C8Rkn2s8ZFqn+saWL5kXrpM0MxxY2S4xZzbGcYr5Cef/Ipiwtbd/RXnSCB5dBgML
 oIyQ==
X-Gm-Message-State: AB4q+uHAVSWga6F80e1pe3fRxaB1Ep3m2c5l4BAaKr6biTkkpYgKRjIz
 MMUEtBIXJFnJAxLXcodMIQ1phkCBgNkOGAKVRSFLMZEJR2/oQKGjrFwuUcDwGqCz6L5I19kbi2N
 5v8nItgo=
X-Gm-Gg: AZFdTZc211ozNVoxDFsq33koQ0fSjB5sacdRszsFtHMCYqiJI0565MlrEehWsfDPRpc
 3O9GjyoE2OXooBYLfM4+Xpw5u0Flw85owAQG3xZ71NIlSibYUDIDfTd0wlbFNSJQkYCSGp+eo85
 riuBB6K6RRdBSG0khbFF7NQcbDsM7oodNTIFTSEMV39FeDCw6TVjiTwx5c9VKaWm8iIDPHVPjgz
 nYBD/dUH2CxE4h9Z1rYnGOZ12nhJLLc9cDpjk+gN0CWC2KrbgtMOELv2ycjhdAT3zkMM6GU9Esu
 woLT8/ITn5T0qhfaqgDoT3y/pIEyr+Uytng/RzU/Ri8Zw3KLHztoZvoPD1y6GJKEQmuqIzHBy4B
 FDAe+WDVlKYCiNSqv/UBN7Vv8EZ3QLqfgs21e5GFKw6mIMvh8lrgfLd3tWAFqOHLwGKLcnUfvs5
 e4Q9lH4P4GkDmzA+oqEZ8sDITGXcZcK/13/VublLisO/hTf2SVaWeJMReQKhRzS8AYwwLEWzKCQ
 Dx47JNkHVlaDRcXkNZ66RwNt8/rWRAVE5kaRhJOhrtgQRS1CgtEdkN7HWLoevuAKvIQMDxYYYWJ
 +5ZleE0IkoHkuDsqS/znihudeYxtUTcwj8ibNZB0N/4m0w==
X-Received: by 2002:a17:903:32cd:b0:2eb:1bba:abbd with SMTP id
 d9443c01a7336-2f42c574e40mr57847555ad.60.1796895004192; 
 Thu, 10 Dec 2026 01:30:04 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.187])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f434dd5dabsm31009105ad.57.2026.12.10.01.30.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:30:03 -0800 (PST)
Date: Thu, 10 Dec 2026 17:29:59 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com, rick@andestech.com,
 ycliang@andestech.com, e@freeshell.de
Subject: Re: [PATCH v3 0/2] riscv: spl: Add BOOT_DEVICE_UFS via common
 asm-generic/spl.h
Message-ID: <axpxF8mJ8hLOYAIG@lliang-1876.localdomain>
References: <20261107020547.2021618-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261107020547.2021618-1-urvashi.sharma@oss.qualcomm.com>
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 06:05:45PM -0800, Urvashi Sharma wrote:
> Following Tom's review of v2, add a common include/asm-generic/spl.h
> with the BOOT_DEVICE_* list, use it for RISC-V, and then add
> BOOT_DEVICE_UFS to it. Other architectures that do not need ROM-defined
> values can switch to the common header in follow-up patches.
> 
> Changes in v3:
> - Add include/asm-generic/spl.h with the common BOOT_DEVICE list and use
>   it for RISC-V, as suggested by Tom Rini
> - Split into a move patch and a BOOT_DEVICE_UFS patch
> 
> Changes in v2:
> - Add a comment documenting that BOOT_DEVICE_NONE must stay last
> - Explain in the commit message that BOOT_DEVICE_* values are
>   SPL-internal, so this is not an ABI change
> 
> Urvashi Sharma (2):
>   riscv: spl: Move BOOT_DEVICE enum to asm-generic/spl.h
>   spl: Add BOOT_DEVICE_UFS
> 
>  arch/riscv/include/asm/spl.h | 22 +--------------------
>  include/asm-generic/spl.h    | 38 ++++++++++++++++++++++++++++++++++++
>  2 files changed, 39 insertions(+), 21 deletions(-)
>  create mode 100644 include/asm-generic/spl.h

For the whole series,

Reviewed-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
